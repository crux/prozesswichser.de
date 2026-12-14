// DNS for prozesswichser.de, applied with DNSControl (make dns-preview, make dns-push).
// DNSControl owns the whole zone: a push deletes every record that is not listed here.
// Provider docs: https://docs.dnscontrol.org/provider/hostingde (http.net uses the same API).

// "none": DNSControl never changes the domain's delegation at the registry.
var REG_NONE = NewRegistrar("none");

// The zone stays on http.net's own nameservers.
// No trailing dots: DNSControl 5 rejects "ns1.routing.net." here, cannot determine
// the nameservers, and then plans to DELETE the zone's NS records.
var DSP_HTTPNET = NewDnsProvider("http.net", {
  default_ns: ["ns1.routing.net", "ns2.routing.net", "ns3.routing.net"],
});

// GitHub Pages, apex domain:
// https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/managing-a-custom-domain-for-your-github-pages-site
var GITHUB_PAGES_A = ["185.199.108.153", "185.199.109.153", "185.199.110.153", "185.199.111.153"];
var GITHUB_PAGES_AAAA = ["2606:50c0:8000::153", "2606:50c0:8001::153", "2606:50c0:8002::153", "2606:50c0:8003::153"];

D("prozesswichser.de", REG_NONE, DnsProvider(DSP_HTTPNET),
  // Same TTL as the NS records http.net created, so DNSControl leaves them unchanged.
  {ns_ttl: "86400"},
  DefaultTTL(3600),

  // The site, on GitHub Pages. Added only after GitHub showed the domain as
  // verified (2026-12-14), so nobody else could claim it while it points at GitHub.
  GITHUB_PAGES_A.map(function (ip) { return A("@", ip); }),
  GITHUB_PAGES_AAAA.map(function (ip) { return AAAA("@", ip); }),
  CNAME("www", "crux.github.io."),

  // Only Let's Encrypt (used by GitHub Pages) may issue certificates for this domain.
  CAA("@", "issue", "letsencrypt.org"),

  // No mail is sent from this domain: tell receivers to reject anything that claims otherwise.
  TXT("@", "v=spf1 -all"),
  TXT("_dmarc", "v=DMARC1; p=reject;"),

  // GitHub domain verification for the account "crux" (github.com/settings/pages).
  // It stops other GitHub accounts from claiming this domain for their Pages sites.
  // Keep it: GitHub may check it again later.
  TXT("_github-pages-challenge-crux", "02bbd2a0b4d2589b8c89d5a05bf3b6"),

  END
);

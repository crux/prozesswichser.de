// DNS for prozesswichser.de, applied with DNSControl (make dns-preview, make dns-push).
// DNSControl owns the whole zone: a push deletes every record that is not listed here.
// Provider docs: https://docs.dnscontrol.org/provider/hostingde (http.net uses the same API).

// "none": DNSControl never changes the domain's delegation at the registry.
var REG_NONE = NewRegistrar("none");

// The zone stays on http.net's own nameservers.
var DSP_HTTPNET = NewDnsProvider("http.net", {
  default_ns: ["ns1.routing.net.", "ns2.routing.net.", "ns3.routing.net."],
});

// GitHub Pages, apex domain:
// https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/managing-a-custom-domain-for-your-github-pages-site
var GITHUB_PAGES_A = ["185.199.108.153", "185.199.109.153", "185.199.110.153", "185.199.111.153"];
var GITHUB_PAGES_AAAA = ["2606:50c0:8000::153", "2606:50c0:8001::153", "2606:50c0:8002::153", "2606:50c0:8003::153"];

D("prozesswichser.de", REG_NONE, DnsProvider(DSP_HTTPNET),
  DefaultTTL(3600),

  GITHUB_PAGES_A.map(function (ip) { return A("@", ip); }),
  GITHUB_PAGES_AAAA.map(function (ip) { return AAAA("@", ip); }),
  CNAME("www", "crux.github.io."),

  // Only Let's Encrypt (used by GitHub Pages) may issue certificates for this domain.
  CAA("@", "issue", "letsencrypt.org"),

  // No mail is sent from this domain: tell receivers to reject anything that claims otherwise.
  TXT("@", "v=spf1 -all"),
  TXT("_dmarc", "v=DMARC1; p=reject;"),

  // GitHub domain verification for the account "crux". Copy the value from
  // GitHub > Settings > Pages > Add a verified domain, then remove the // below.
  // TXT("_github-pages-challenge-crux", "VALUE-FROM-GITHUB"),

  END
);

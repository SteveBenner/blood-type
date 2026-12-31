# Security

Please report a security problem in private: on GitHub, choose **Security**, then **Report a vulnerability**. Do not open a public issue for it. Name the version, the system, and what an attacker could do.

The newest release is the one that gets fixes.

## How updates are protected

- BloodType asks only this repository's releases on GitHub, over HTTPS.
- Each release has a `release.json` with an Ed25519 signature in `release.json.sig`. The public key is in `boundary/release_home.blood`, and the private key is not kept on GitHub.
- The signed file states the version, and the size and SHA-256 of each download. BloodType refuses a download that differs, and any version that is not newer than its own.
- The signature check uses Blood's own cryptography, which its authors call early and unaudited.
- The macOS app is signed for local use only. It is not notarized by Apple.

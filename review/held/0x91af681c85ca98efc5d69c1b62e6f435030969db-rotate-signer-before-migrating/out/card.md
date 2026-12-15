[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
Tokenization deployments wait on one live reporter key that must rotate first

Contract: STOFactoryManagedUpgradeable 0x91af681c85ca98efc5d69c1b62e6f435030969db · project brickken
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69#code)

Why this severity: Only one reporter key can still sign: the other's account is a Safe running code no signature recovers to.

What happens: The factory deploys a token and an escrow only with a fee report signed by one of two reporter keys; both have signed accepted reports. One key's account is a Safe already running real code that no signature recovers to, so its reports are already refused today; the other's account has no code yet.

What the team can do: Rotate the live reporter key to an account that stays key-only before its holder migrates, and drop the dead Safe membership.

Evidence:
- The [verified source](https://etherscan.io/address/0xbb0b08a9bf9b31185c5b925b1e32baf2d29e1b69#code) recovers each fee report's signer with ecrecover and requires the offchain reporter role.
- A [successful tokenization deployment](https://etherscan.io/tx/0x30bdda2104898285ee697e5ce35c8dda8e28df7efd2f623b66e80e94cba72577) ran under this code; its report recovered to a role member.

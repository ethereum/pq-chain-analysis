[INFORMATIONAL] Check before you migrate · confirmed  (as of 2026-11-18)
WOOL Pouch claims stop if the claim signer's account takes real code

Contract: CaveGamePouchClaim 0x13b4e6316af63773b24482301bb7f2305d82a847 · project wolf-game
Found by: eip-8151-impact · Trusts one signing key, or a set of them; if a holder moves that account to real code, the contract refuses it until the key is replaced.
Holds in ETH and priced tokens: $0 (this address)
Activity: not established
Upgradeable: yes
Code: verified (https://etherscan.io/address/0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966#code)

Why this severity: Nothing breaks unless the signer's account takes real code; the owner can replace the signer first.

What happens: Each wallet claims one WOOL Pouch NFT with a claim signed by one stored signer key, the team's signing server. Claims are open. If the signer's account takes real code, every claim fails until the owner sets a new signer; an EIP-7702 delegation keeps working.

What the team can do: Replace the signer with setSigner before the signing server's account moves to real code.

Evidence:
- [claim](https://etherscan.io/address/0xa0dd2000f3adfa6e13d93aa91d7ede0bfced5966#code) requires the recovered signer to equal the stored signer; setSigner lets the owner replace it.
- The [signer](https://etherscan.io/address/0x78720dde0b4b5c6fa2b1d95c2bd31267ca14d3a7) has no code; the [owner](https://etherscan.io/address/0x25025e203f892f50c357bc0703eaf258879a8def) has sent 708 transactions.

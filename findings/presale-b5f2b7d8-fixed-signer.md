---
id: presale-b5f2b7d8-fixed-signer
format: 2
title: "Presale buyers can never claim their tokens once its fixed key takes real code"
status: confirmed
severity: CRITICAL
justification: "Buyers who paid USDT would never get their tokens: a claim needs the key, and nothing replaces it."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  name: Presale
  code: verified
  code_url: https://etherscan.io/address/0xb5f2b7d8936cc1455b23b178fdb053591996af27#code
  copies: 1
  upgradeable: 'no'
  admin: '0xff189035a74fd4e5ff710f1db96fc4126df55446'
value:
  usd: 50564
  whose: users
  basis: held
activity:
  txs_90d: 0
impact: funds-loss
unfixed: third-party
action: "Mint the sale tokens and let every buyer claim before the signer 0x3033…82c2 takes real code."
evidence_level: source
checks:
- id: signer
  source: '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  file: Presale.sol
  line: 691
  has: address constant SIGNER = 0x303353275c411449A92F5509766F5b8a815282C2;
  says: the signer is a constant
  for:
  - action
  - evidence-1
  - justification
  - what
- id: verify
  source: '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  file: Presale.sol
  line: 738
  has: recover(signature) == SIGNER
  says: the recovered address must equal SIGNER
  for:
  - evidence-1
  - what
- id: claim
  source: '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  file: Presale.sol
  lines:
  - 825
  - 826
  has: _verifySignature(abi.encode(block.chainid, address(this), "claim"), signature);
  says: claim needs the signer's signature
  for:
  - action
  - justification
  - notes
  - what
- id: signer-code
  code: '0x303353275c411449a92f5509766f5b8a815282c2'
  is: empty
  says: the signer has no code
  for:
  - action
  - evidence-2
  - justification
- id: finalize-reverts
  call: '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  fn: finalize()()
  from: '0xff189035a74fd4e5ff710f1db96fc4126df55446'
  reverts: true
  says: finalize reverts when the owner calls it
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  is: '50614013886'
  says: the sale holds 50,614 USDT
  for:
  - what
  - whose
- id: unclaimed
  call: '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  fn: whitelistDeposits(address)(uint256)
  args:
  - '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  is: '50614013886'
  says: all of it is participants' unclaimed deposits
  for:
  - what
  - whose
- id: supply
  call: '0x1fa34d9c32049f2cd775693904cfebb9cfa3927e'
  fn: totalSupply()(uint256)
  is: '0'
  says: no sale token exists yet
  for:
  - what
- id: tok-owner
  call: '0x1fa34d9c32049f2cd775693904cfebb9cfa3927e'
  fn: owner()(address)
  is: '0xff189035a74fd4e5ff710f1db96fc4126df55446'
  says: the sale token's owner is the Presale's owner
  for:
  - what
- id: set-minter
  selector: '0x1fa34d9c32049f2cd775693904cfebb9cfa3927e'
  fn: setMinter(address)
  says: the sale token has setMinter
  for:
  - what
- id: no-1271
  bytecode: '0xb5f2b7d8936cc1455b23b178fdb053591996af27'
  has: 1626ba7e
  absent: true
  says: no ERC-1271 selector
  for:
  - what
- id: tok-owner-code
  code: '0xff189035a74fd4e5ff710f1db96fc4126df55446'
  is: empty
  says: "the token's owner is an account with no code"
  for: [action, notes]
- id: tok-owner-nonce
  nonce: '0xff189035a74fd4e5ff710f1db96fc4126df55446'
  is: 10
  says: "it has sent 10 transactions"
  for: [action, notes]
- id: set-minter-runs
  call: '0x1fa34d9c32049f2cd775693904cfebb9cfa3927e'
  data: '0xfca3b5aa000000000000000000000000ff189035a74fd4e5ff710f1db96fc4126df55446'
  from: '0xff189035a74fd4e5ff710f1db96fc4126df55446'
  is: '0x'
  says: "the token's owner can name a minter"
  for: [action, what, notes]
- id: set-minter-refused
  call: '0x1fa34d9c32049f2cd775693904cfebb9cfa3927e'
  data: '0xfca3b5aa000000000000000000000000ff189035a74fd4e5ff710f1db96fc4126df55446'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: "Ownable: caller is not the owner"
  says: "nobody else can"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: r-b5f2b7d8-2, the row's refuter
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-1, the reader who settled the row
  date: 2026-12-01
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Presale: deposits and claims need an ECDSA signature from a signer fixed in code. finalize reverts
    even for the owner, so the 50,614 USDT is stuck today whatever the signer does; claim has no finalized gate
    and could still pay if the token''s owner funds the presale, and then needs the signer: liveness. Re-rated MEDIUM
    to INFORMATIONAL, PQ-17. The first refuter''s objection was applied by the author; a second refuter checked
    the claim path and agreed.'
- who: "skylenet:T-01a2bffe-51b3-7155-9cbc-e7830a824901, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Node and source checks confirm claim needs ECDSA recovery equal to the constant SIGNER, finalize reverts, the sale holds 50,614 USDT, and the token supply is 0."
  claims: "800e04692272ac0d6a52881cba113a124fb717247089a0029b8a6187a267d598"
related: []
---

## What happens

Buyers paid 50,614 USDT into this presale and get their tokens only by a claim that needs the ECDSA signature of a key fixed in the code. If that key's account takes real code, no claim passes and nothing replaces the key. The sale tokens are not minted yet; the token's owner can still do it.

## Evidence

- [_verifySignature](https://etherscan.io/address/0xb5f2b7d8936cc1455b23b178fdb053591996af27#code) requires the recovered address to equal the constant SIGNER.
- The signer [0x3033…82c2](https://etherscan.io/address/0x303353275c411449a92f5509766f5b8a815282c2) has no code at the block.

## Reviewer notes

### Mechanism

SIGNER is a constant (Presale.sol, line 691). _verifySignature (line 738) recovers with ECDSA and requires SIGNER; deposit (749) and claim (825-826) call it. claim pays a share of the Presale's sale-token balance. At the block finalize, called by the owner, reverts, the sale token's supply is 0, and the USDT has no other exit. The sale token's owner is the Presale's owner, a live account, and the token has setMinter, so sale tokens could still reach the Presale; claims would then need SIGNER. No setter or upgrade path exists for SIGNER. Amended text: participants send the key's signature and lose their deposit or claim when it is refused; the key does not lose, they cannot make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17). The 50,614 USDT has no exit whatever the signer does, because finalize reverts; what buyers would lose is the claim on the tokens they paid for. No update path: CRITICAL.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: the final selector is absent from the code.
- Ruled out: a setter for SIGNER: it is a constant and the contract is not a proxy.
- Ruled out: the signer locking the USDT: it is already without an exit because finalize reverts.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-01: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: moved back from fixed/ with unfixed third-party: the one who loses cannot make the key vouch, and no direct call replaces it (#4903).
- 2026-12-28: INFORMATIONAL to CRITICAL: buyers have paid, their claim needs the fixed key, and nothing replaces it (the census's rule on #6055, #6070).
- 2026-12-29: the token owner's call that lets the sale tokens be minted was run (#6034).

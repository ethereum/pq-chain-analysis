---
id: cozyyety-f0e88e3a-fixed-signer
format: 2
title: Presale mint signer must not move its account to real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, presale buyers lose the presale mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf0e88e3a135451d7be1fb5511f31ca45548601a4'
  name: CozyYety
  code: verified
  code_url: https://etherscan.io/address/0xf0e88e3a135451d7be1fb5511f31ca45548601a4#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdc5924c6fd5726741c6a27a35bd555c2476466dc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: Keep the presale off, or sell only through the public sale, once the presale signer's account takes real code.
evidence_level: source
checks:
- id: signer-src
  source: '0xf0e88e3a135451d7be1fb5511f31ca45548601a4'
  file: contracts/Contract.sol
  line: 1658
  has: address private presale_signer_Address = 0x5D7f41b8407A167b2f70c39E1C0E762C4b9FF1AD;
  says: the presale signer is an address written into the source
  for:
  - evidence-1
  - what
- id: signer-slot
  storage: '0xf0e88e3a135451d7be1fb5511f31ca45548601a4'
  slot: '0x11'
  is: '0x0000000000000000000000005d7f41b8407a167b2f70c39e1c0e762c4b9ff1ad'
  says: storage slot 17 holds that signer address at the block
  for:
  - what
- id: ecdsa
  source: '0xf0e88e3a135451d7be1fb5511f31ca45548601a4'
  file: contracts/Contract.sol
  line: 1678
  has: return signer == hash.recover(signature);
  says: the signature is recovered with ECDSA and compared with the signer; no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: presale-require
  source: '0xf0e88e3a135451d7be1fb5511f31ca45548601a4'
  file: contracts/Contract.sol
  line: 1708
  has: require(matchAddresSigner(signature, PRESALE_SIG_WORD, presale_signer_Address)
  says: presaleBuy requires the signature to match the presale signer
  for:
  - evidence-1
  - what
- id: buy-src
  source: '0xf0e88e3a135451d7be1fb5511f31ca45548601a4'
  file: contracts/Contract.sol
  line: 1696
  has: require(saleLive, "SALE_CLOSED");
  says: buy asks only that the public sale is live, with no signature
  for:
  - what
- id: signer-code
  code: '0x5d7f41b8407a167b2f70c39e1c0e762c4b9ff1ad'
  is: empty
  says: the presale signer has no code at the block
  for:
  - what
- id: signer-nonce
  nonce: '0x5d7f41b8407a167b2f70c39e1c0e762c4b9ff1ad'
  is: 0
  says: the presale signer has never sent a transaction
  for:
  - what
- id: presale-off
  call: '0xf0e88e3a135451d7be1fb5511f31ca45548601a4'
  fn: presaleLive()(bool)
  is: 'false'
  says: the presale is off at the block
  for:
  - action
  - justification
  - what
- id: sale-on
  call: '0xf0e88e3a135451d7be1fb5511f31ca45548601a4'
  fn: saleLive()(bool)
  is: 'true'
  says: the public sale is open at the block
  for:
  - action
  - justification
  - what
- id: price-zero
  call: '0xf0e88e3a135451d7be1fb5511f31ca45548601a4'
  fn: YETY_PRICE()(uint256)
  is: '0'
  says: the mint price is 0 at the block
  for:
  - justification
  - what
- id: tx2021
  tx: '0x7934b01031bf3ee432ed419c41e70ba9b0a5ef86bbb9e89987d3eb0e82a56936'
  to: '0xf0e88e3a135451d7be1fb5511f31ca45548601a4'
  ok: true
  says: a presaleBuy call in 2021 succeeded
  for:
  - evidence-2
- id: "who-sends"
  source: "0xf0e88e3a135451d7be1fb5511f31ca45548601a4"
  file: "contracts/Contract.sol"
  line: 1716
  has: "_safeMint(msg.sender, totalSupply() + 1);"
  says: "presaleBuy acts for its sender: presale buyers send it with the signature"
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-f0e88e3a, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: Presale mint signer must not move its account to real code. Presale mints need a signature from
    one address written into the contract''s source. If that address moved its account to real code, its signatures
    would stop counting; an EIP-7702 delegation keeps working. Today the presale is off and public minting is open
    at price 0. INFORMATIONAL PQ-17 (confirmed), moved from the old entry. Refuter agree.'
- who: "skylenet:T-01a2bc68-3b36-7624-afa5-d343a0a58ce7, DeepSeek"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: presaleBuy requires matchAddresSigner comparing ECDSA recover to presale_signer_Address set at line 1658 (slot 17), no setter or 1271; presale off, public sale on; signer no code; buyers lose, unfixed third-party"
  claims: "fe386243d88ef08f04393819c9e2c1ffe0f19c74b941eceaafa927b103351a2b"
related: []
---

## What happens

Presale mints need a signature from one address written into the contract's source. If that address moved its account to real code, its signatures would stop counting. Presale buyers cannot make it vouch; a 7702 delegation still works. Today the presale is off and public minting is open at price 0.

## Evidence

- [presaleBuy](https://etherscan.io/address/0xf0e88e3a135451d7be1fb5511f31ca45548601a4#code) requires a signature that recovers to the stored presale signer.
- [A 2021 presale mint](https://etherscan.io/tx/0x7934b01031bf3ee432ed419c41e70ba9b0a5ef86bbb9e89987d3eb0e82a56936) went through this path.

## Reviewer notes

### Mechanism

presaleBuy (line 1706) requires matchAddresSigner(signature, word, presale_signer_Address) (line 1708), which recovers the signature over keccak(msg.sender, word) with ECDSA and compares it with the signer (lines 1673-1679). The signer is a private variable set at line 1658 to 0x5d7f41b8...; it is also in storage slot 17. The source has no function that writes it; the owner functions (transferOwnership, renounceOwnership, toggles, setters) do not touch it. There is no ERC-1271 branch. Under EIP-8151 a recovery that returns an account with real code returns nothing, so the comparison fails. buy() (lines 1695-1704) needs no signature. Amended text: presale buyers need the key's signature and lose the presale mint when it is refused; the key's holder doesn't, they can't make it vouch, and no function called directly replaces it: unfixed third-party (patterns.md PQ-17).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The old note said the signer is the owner: false. The owner is 0xdc5924c6..., an EIP-7702 delegated account with 114 transactions; the signer is 0x5d7f41b8..., a different address with no code and nonce 0.
- Ruled out: No ERC-1271 path: matchAddresSigner only recovers (lines 1673-1679).
- Ruled out: Direct path: buy() (lines 1695-1704) mints with no signature while saleLive is true; the contract holds no ETH or tokens.
- Ruled out: Presale is off at the block, but the owner can switch it on again (togglePresaleStatus, not locked: locked is false), so the path is not closed for good.
- Ruled out: Nothing here fails under EIP-8151 with nobody migrating: the recovery is not given a fixed gas amount (ECDSA library, plain ecrecover).
- Ruled out: The last two calls to the contract (setApprovalForAll, a Multicall3 aggregate) recovered nothing; I read no cited transaction beyond the 2021 presale mint.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#6011).
- 2026-12-28: #6037: the action was empty; filled.

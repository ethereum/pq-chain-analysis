---
id: tacticalgear-cc6f2dd6-rotate-signer-before-migrating
format: 2
title: TacticalGear free mints stop if its signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcc6f2dd643589d47987566afe17bae948dbc2c14'
  name: TacticalGear
  code: verified
  code_url: https://etherscan.io/address/0xcc6f2dd643589d47987566afe17bae948dbc2c14#code
  copies: 1
  upgradeable: 'no'
  admin: '0xb501967f5dc5070160fa05690691ca376d68feda'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Set a new signer with setSignerAddress before the current signer's account moves to real code.
evidence_level: source
checks:
- id: freemint
  source: '0xcc6f2dd643589d47987566afe17bae948dbc2c14'
  file: contracts/TacticalGear.sol
  line: 80
  has: require(isValidSignature(signerAddress, max, packs, signature), 'Invalid signature');
  says: freeMint requires a valid signature from the stored signer
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xcc6f2dd643589d47987566afe17bae948dbc2c14'
  file: contracts/TacticalGear.sol
  line: 288
  has: return signer == ECDSA.recover(keccak256(abi.encodePacked(_msgSender(), max, amount)), signature);
  says: the signature is recovered with ECDSA and compared with the signer; no ERC-1271 branch
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0xcc6f2dd643589d47987566afe17bae948dbc2c14'
  file: contracts/TacticalGear.sol
  lines:
  - 278
  - 280
  has: function setSignerAddress(address _signerAddress) public onlyOwner {
  says: the owner replaces the signer key
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xcc6f2dd643589d47987566afe17bae948dbc2c14'
  fn: owner()(address)
  is: '0xb501967f5dc5070160fa05690691ca376d68feda'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
- id: owner-nonce
  nonce: '0xb501967f5dc5070160fa05690691ca376d68feda'
  is: 53
  says: the owner account has sent transactions
  for:
  - evidence-2
- id: signer
  storage: '0xcc6f2dd643589d47987566afe17bae948dbc2c14'
  slot: '0x9'
  is: '0x0000000000000000000000007543e9d4a1b06031f0b4676836cc045c760206b6'
  says: the stored signer address (slot 9) is set
  for:
  - what
- id: signer-code
  code: '0x7543e9d4a1b06031f0b4676836cc045c760206b6'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: presale
  call: '0xcc6f2dd643589d47987566afe17bae948dbc2c14'
  fn: isPresale()(bool)
  is: true
  says: the presale is open
  for:
  - what
- id: dealer
  call: '0xcc6f2dd643589d47987566afe17bae948dbc2c14'
  fn: isDealerAvailable()(bool)
  is: true
  says: minting is enabled
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-cc6f2dd6, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-148, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 notice: TacticalGear freeMint needs one stored signer''s ECDSA signature; owner can setSignerAddress.
    Open. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-148"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim rests on a passing check of the source or the node at the block; the signature path, the fix path and the rating hold."
  claims: "92dba73f49410b4652d5f5e5de83177483348636b03a3f4224bc174217ea1f5f"
related: []
---

## What happens

TacticalGear lets allow-listed buyers mint free packs with an ECDSA signature from one stored signer key. Its presale and minting are open at this block. If the signer's account takes real code, free mints fail; an EIP-7702 delegation keeps working.

## Evidence

- [freeMint](https://etherscan.io/address/0xcc6f2dd643589d47987566afe17bae948dbc2c14#code) requires that the ECDSA-recovered address equals the stored signer.
- The [owner](https://etherscan.io/address/0xb501967f5dc5070160fa05690691ca376d68feda) can replace the signer with setSignerAddress.

## Reviewer notes

### Mechanism

freeMint (lines 74-85) requires isPresale, then isValidSignature(signerAddress, max, packs, signature), then the per-buyer limit, then mint(), which requires isDealerAvailable, at most 10 packs and the supply cap. isValidSignature (lines 282-289) compares signerAddress with OpenZeppelin ECDSA.recover of keccak256(sender, max, amount); recover reverts when ecrecover returns zero. There is no ERC-1271 branch. setSignerAddress (line 278-280, onlyOwner) replaces signerAddress. At block 26,438,999: isPresale and isDealerAvailable are true; 2,190 of 26,664 tokens are minted; signerAddress (slot 9) is 0x7543…06b6, an account with no code and nonce 0; owner is 0xb501…feda, an account with no code and nonce 53. publicMint is a paid path for holders of the 0n1 collection, not a free mint.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: isValidSignature has none (lines 282-289).
- Ruled out: a closed path: isPresale and isDealerAvailable are both true at the block, and the supply cap is not reached.
- Ruled out: an unset key: slot 9 holds a non-zero signer address.
- Ruled out: a dead owner: the owner has sent 53 transactions and holds no code.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

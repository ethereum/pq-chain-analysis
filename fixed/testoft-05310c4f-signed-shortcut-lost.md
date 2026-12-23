---
id: testoft-05310c4f-signed-shortcut-lost
format: 2
title: TestOFT holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses permit only by moving its account to real code, and approve still sets the same allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x05310c4f78da2823be12d4dac4788db9f6521340'
  name: TestOFT
  code: verified
  code_url: https://etherscan.io/address/0x05310c4f78da2823be12d4dac4788db9f6521340#code
  copies: 2
  family: e8fe60bdfa9927e577cd5159a5ba1bb0
  admin: '0xee8fd88dd5d0a5e1e871a9440388ce2132f4a179'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders whose accounts will take real code to set allowances with approve; permit stops working for
  them.
evidence_level: source
checks:
- id: recover
  source: '0x05310c4f78da2823be12d4dac4788db9f6521340'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit
  source: '0x05310c4f78da2823be12d4dac4788db9f6521340'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/extensions/ERC20Permit.sol
  lines:
  - 42
  - 65
  has: if (signer != owner) {
  says: permit has no pause modifier, reverts unless the signer is the holder named in the call, then sets that
    holder's allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x05310c4f78da2823be12d4dac4788db9f6521340'
  file: lib/openzeppelin-contracts/contracts/token/ERC20/ERC20.sol
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: oft
  source: '0x05310c4f78da2823be12d4dac4788db9f6521340'
  file: src/TestOFT.sol
  line: 10
  has: contract TestOFT is OFT, ERC20Permit {
  says: the contract is a LayerZero OFT token with OpenZeppelin permit
  for:
  - what
- id: full-gas
  source: '0x05310c4f78da2823be12d4dac4788db9f6521340'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery uses Solidity ecrecover with all remaining gas, no fixed amount
  for:
  - notes
- id: mint
  source: '0x05310c4f78da2823be12d4dac4788db9f6521340'
  file: src/TestOFT.sol
  lines:
  - 18
  - 20
  has: _mint(_owner, INITIAL_SUPPLY);
  says: the constructor mints the initial supply to the owner when asked
  for:
  - notes
- id: code
  code: '0x05310c4f78da2823be12d4dac4788db9f6521340'
  is: contract
  says: the token's code is in place at the block, so permit can run
  for:
  - what
- id: no-1271
  selector: '0x05310c4f78da2823be12d4dac4788db9f6521340'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a holder through ERC-1271
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  selector: '0x05310c4f78da2823be12d4dac4788db9f6521340'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a holder through the legacy ERC-1271 interface
  for:
  - what
- id: supply
  call: '0x05310c4f78da2823be12d4dac4788db9f6521340'
  fn: totalSupply()(uint256)
  is: '100000000000000000000000'
  says: 100,000 tokens (18 decimals) exist at the block
  for:
  - evidence-3
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-05310c4f, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-116, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: TestOFT, set up at its own address (100,000 supply): permit checked by ECDSA only, approve the
    direct twin, live with no pause. PQ-19 migration notice, INFORMATIONAL (was LOW), impact liveness. Refuter agreed;
    no corrections.'
- who: "reader-116"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA.recover and must equal the owner, approve direct; no ERC-1271 selector; supply 100,000 read"
  claims: "c509382433e8a65d6fc6e9cbfa829a464932158d1dac518bce89c3100f241a1d"
related: []
---

## What happens

This token sets an allowance when the holder calls approve, or when an ECDSA signature to permit recovers the holder. A holder whose account takes real code loses permit but can still call approve; an EIP-7702 delegation keeps working. Permit has no pause and is live; 100,000 tokens exist.

## Evidence

- [permit](https://etherscan.io/address/0x05310c4f78da2823be12d4dac4788db9f6521340#code) sets the allowance only when ECDSA recovers the holder named in the call.
- [approve](https://etherscan.io/address/0x05310c4f78da2823be12d4dac4788db9f6521340#code) sets the caller's own allowance directly, with no signature.
- [The token](https://etherscan.io/address/0x05310c4f78da2823be12d4dac4788db9f6521340#readContract) has 100,000 tokens in supply at the block.

## Reviewer notes

### Mechanism

TestOFT (src/TestOFT.sol line 10) inherits the LayerZero OFT and OpenZeppelin ERC20Permit and overrides neither permit nor approve. permit (ERC20Permit.sol lines 42-65) checks the signer's deadline, hashes the EIP-712 permit with the holder's next nonce, recovers the signer with ECDSA.recover, which calls ecrecover with all remaining gas (ECDSA.sol line 148), reverts unless the signer equals the owner argument, and sets that owner's allowance. There is no ERC-1271 branch. approve (ERC20.sol lines 120-124) sets the caller's own allowance with no signature. No pause, flag, window or cap sits on either path; the owner's functions only set LayerZero peers, delegate and options. The constructor mints 100,000 tokens to the owner when asked (TestOFT.sol lines 18-20); totalSupply is 100,000 tokens at the block.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with real code: permit has none (ERC20Permit.sol lines 42-65) and the runtime code holds neither isValidSignature selector.
- Ruled out: a failure with nobody migrating: ecrecover is called with all remaining gas, no fixed gas amount.
- Ruled out: implementation code unused on its own: the source has no delegatecall or initializer, and the constructor's supply of 100,000 tokens exists at this address.
- Ruled out: a second signed path: permit is the only recovery in the source.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

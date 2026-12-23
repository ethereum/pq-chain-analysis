---
id: sbtoken-v4-acb66936-fixed-signer
format: 2
title: SBToken_V4 stops minting if its fixed owner account moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Mints need the owner's ECDSA signature and the owner key cannot be replaced; a migration notice.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xacb6693625712cc47c318d5b5c0c0050b1b873e1'
  name: SBToken_V4
  code: verified
  code_url: https://etherscan.io/address/0xacb6693625712cc47c318d5b5c0c0050b1b873e1#code
  copies: 1
  upgradeable: 'no'
  admin: '0xe3411d7ba6e99d4228e304ed1bbb4dff14813070'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Keep the owner account off real code, or deploy a new token contract with a replaceable signer before migrating
  it.
evidence_level: source
checks:
- id: verify
  source: '0xacb6693625712cc47c318d5b5c0c0050b1b873e1'
  file: contracts/SBToken_V4.sol
  line: 93
  has: return nonces[_aSBT.to] == _aSBT.nonce && _signer == _aSBT.emitent && _signer == owner;
  says: verify passes only when the recovered signer equals the stored owner
  for:
  - evidence-1
  - justification
  - what
- id: attest-require
  source: '0xacb6693625712cc47c318d5b5c0c0050b1b873e1'
  file: contracts/SBToken_V4.sol
  line: 97
  has: require(verify(_aSBT, _signature), "Invalid signature");
  says: attest reverts unless verify passes
  for:
  - evidence-1
  - what
- id: attest-sender
  source: '0xacb6693625712cc47c318d5b5c0c0050b1b873e1'
  file: contracts/SBToken_V4.sol
  line: 98
  has: require(_aSBT.to == msg.sender, "Invalid sender");
  says: the recipient itself sends the owner's signature
  for:
  - what
- id: owner-set
  source: '0xacb6693625712cc47c318d5b5c0c0050b1b873e1'
  file: contracts/SBToken_V4.sol
  line: 63
  has: owner = msg.sender;
  says: the constructor sets owner to the deployer; this is the only assignment of owner in the contract
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-transfer
  selector: '0xacb6693625712cc47c318d5b5c0c0050b1b873e1'
  fn: transferOwnership(address)
  absent: true
  says: the code has no ownership transfer function
  for:
  - action
  - justification
  - what
- id: ecdsa-zero
  source: '0xacb6693625712cc47c318d5b5c0c0050b1b873e1'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 157
  - 159
  has: if (signer == address(0)) {
  says: a zero result from ecrecover is an error, which recover turns into a revert
  for:
  - what
- id: owner-call
  call: '0xacb6693625712cc47c318d5b5c0c0050b1b873e1'
  fn: owner()(address)
  is: '0xe3411d7ba6e99d4228e304ed1bbb4dff14813070'
  says: the owner at the block
  for:
  - evidence-2
- id: owner-eoa
  code: '0xe3411d7ba6e99d4228e304ed1bbb4dff14813070'
  is: empty
  says: the owner account has no code at the block
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0xe3411d7ba6e99d4228e304ed1bbb4dff14813070'
  is: 175
  says: the owner account has sent 175 transactions
  for:
  - notes
- id: minted
  storage: '0xacb6693625712cc47c318d5b5c0c0050b1b873e1'
  slot: '0x4'
  is: 3
  says: 'currentTokenId: three tokens were minted by the block'
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-acb66936, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-198, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: SBToken_V4 mints only on an EIP-712 approval signed by its owner, which only the constructor sets
    and nothing replaces; if the owner''s account takes real code every mint reverts. Three tokens are minted at
    the block; burn needs no signature. PQ-17, INFORMATIONAL, liveness, unfixed: third-party: users send the mint
    with the owner''s signature and cannot make a fixed key vouch (PQ-17''s owner rulings #3442 and #3437). The
    refuter agreed with no objection; no correction by the reader.'
- who: "reader-198"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: SBToken_V4.sol:93 requires the signer to be owner, set only at line 63 with no transferOwnership; line 98 makes the recipient send, so unfixed: third-party holds"
  claims: "36919a246379174325982cb586369cb7fa4e4230d60fe21bbb981b2e3986855e"
related: []
---

## What happens

A user mints a soulbound token by sending a signature of the owner, a key set at deployment that no function replaces. If the owner's account takes real code, every mint reverts; users who send the signatures cannot make it vouch. An EIP-7702 delegation keeps working.

## Evidence

- [verify](https://etherscan.io/address/0xacb6693625712cc47c318d5b5c0c0050b1b873e1#code) recovers the signer with ECDSA and requires it to equal owner, and attest requires that check.
- [The constructor](https://etherscan.io/address/0xacb6693625712cc47c318d5b5c0c0050b1b873e1#code) sets owner to the deployer; the owner is an account without code at the block.

## Reviewer notes

### Mechanism

attest(approveSBT, signature) calls verify, which hashes the EIP-712 struct (emitent, to, nonce, path) and recovers the signer with OpenZeppelin ECDSA.recover; it passes only if the stored nonce of `to` matches and the signer equals both emitent and owner (line 93). attest then requires to == msg.sender (line 98), so the recipient submits the owner's signature in its own transaction, and mints one token per address. owner is written only in the constructor (line 63); the contract has no ownership transfer, no proxy and no upgrade path. Under EIP-8151, once the owner's account has real code ecrecover returns zero, ECDSA.recover reverts with an invalid signature, and every attest reverts. The recipient sends the transaction but cannot make the owner's account vouch, so the amended text does not cover it. burn needs no signature and keeps working. Three tokens were minted by the block (currentTokenId in slot 4 is 3); the owner account has nonce 175 and no code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for an owner with code: verify has none (lines 85-94).
- Ruled out: an empty answer read as a match: ECDSA.recover reverts when ecrecover returns zero (ECDSA.sol lines 157-159), so nobody passes once the owner has code.
- Ruled out: a way to replace owner: the 136-line contract assigns owner only in the constructor (line 63), and the code has no transferOwnership selector.
- Ruled out: the key already a contract or unset: owner() is 0xe3411d7ba6e99d4228e304ed1bbb4dff14813070, which has no code and nonce 175 at the block.
- Ruled out: a rated issue by the change alone: the recovery goes through ECDSA.recover with all gas forwarded; no fixed gas amount appears in the source.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.

---
id: toadallychillcrests-fcc0d544-rotate-signer-before-migrating
format: 2
title: Crest mint vouchers stop working if the signer key moves to real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer account takes real code; the owner can replace the signer with setSigner.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6'
  name: ToadallyChillCrests
  code: verified
  code_url: https://etherscan.io/address/0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfde98e36abdec697d30c8853017715567d08d8c5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the voucher signer with setSigner before moving the signer key's account to real code.
evidence_level: source
checks:
- id: ecdsa
  source: '0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6'
  file: src/ToadallyChillCrests.sol
  lines:
  - 85
  - 86
  has: require(recovered == authorizedSigner, "bad signature");
  says: claim recovers the voucher signature with ECDSA and requires it to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: setsigner
  source: '0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6'
  file: src/ToadallyChillCrests.sol
  lines:
  - 96
  - 97
  has: function setSigner(address signer) external onlyOwner {
  says: the owner can replace the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercheck
  source: '0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6'
  file: lib/openzeppelin-contracts/contracts/access/Ownable.sol
  line: 64
  has: if (owner() != _msgSender()) {
  says: onlyOwner checks the caller, not a signature
  for:
  - justification
  - what
- id: owner
  call: '0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6'
  fn: owner()(address)
  is: '0xfde98e36abdec697d30c8853017715567d08d8c5'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6'
  fn: authorizedSigner()(address)
  is: '0xfde98e36abdec697d30c8853017715567d08d8c5'
  says: the voucher signer at the block is the owner's own account
  for:
  - action
  - what
- id: signercode
  code: '0xfde98e36abdec697d30c8853017715567d08d8c5'
  is: empty
  says: the signer account has no code at the block
  for:
  - what
- id: signernonce
  nonce: '0xfde98e36abdec697d30c8853017715567d08d8c5'
  is: 12
  says: the signer and owner account has sent 12 transactions
  for:
  - notes
- id: crest1
  call: '0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6'
  fn: crestExists(uint256)(bool)
  args:
  - 1
  is: false
  says: crest 1 is not configured
  for:
  - what
- id: crest2
  call: '0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6'
  fn: crestExists(uint256)(bool)
  args:
  - 2
  is: false
  says: crest 2 is not configured
  for:
  - what
- id: crest3
  call: '0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6'
  fn: crestExists(uint256)(bool)
  args:
  - 3
  is: false
  says: crest 3 is not configured
  for:
  - what
- id: minted1
  call: '0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6'
  fn: totalMinted(uint256)(uint256)
  args:
  - 1
  is: 0
  says: no crest 1 minted
  for:
  - what
- id: minted2
  call: '0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6'
  fn: totalMinted(uint256)(uint256)
  args:
  - 2
  is: 0
  says: no crest 2 minted
  for:
  - what
- id: minted3
  call: '0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6'
  fn: totalMinted(uint256)(uint256)
  args:
  - 3
  is: 0
  says: no crest 3 minted
  for:
  - what
- id: unpaused
  call: '0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6'
  fn: paused()(bool)
  is: false
  says: the contract is not paused
  for:
  - notes
- id: early-logs
  logs: '0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6'
  topic: '0x33048783cc1f11c711e77155451221aa2e20d9626bf77452990cae8c05045b52'
  from: 25445732
  to: 25447731
  count: 0
  says: no crest was configured in the first 2,000 blocks after deployment
  for:
  - notes
- id: fees
  nonce: '0xfde98e36abdec697d30c8853017715567d08d8c5'
  is: 12
  says: the owner has sent only 12 transactions by the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-17
reviews:
- who: r-fcc0d544, the row's refuter
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-60, the reader who settled the row (also its author)
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: ToadallyChillCrests. claim mints a crest for a voucher signed by one stored key; the owner, the same
    live key, can name another with setSigner. PQ-17, INFORMATIONAL. The author left one question open: whether
    a crest was ever set up. Answered by the reader: the contract emitted only its two deployment logs up to the
    block (XATU), so none was; the mechanism says so. The refuter agreed with the card before that edit.'
- who: "reader-60"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim requires a voucher recovered to authorizedSigner; owner, a live key, replaces it with setSigner; crests 1 to 3 unset, read at the block."
  claims: "7262df4c774ff8b05ec868b3855cb9964d6143e54da53ee637abb3a8534052bf"
related: []
---

## What happens

It mints a crest only for a voucher signed with ECDSA by one stored signer key. If that key's account takes real code, vouchers stop working; an EIP-7702 delegation still works. The owner, the same key, can name a new signer with setSigner. At the block, crests 1 to 3 are not set up, none minted.

## Evidence

- [claim](https://etherscan.io/address/0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6#code) recovers the voucher signature and requires it to equal authorizedSigner.
- [setSigner](https://etherscan.io/address/0xfcc0d5440fe24c95b4f704651b1c16df9eb108f6#code) lets the owner replace the signer at any time.

## Reviewer notes

### Mechanism

claim (src/ToadallyChillCrests.sol, lines 77-92) requires the contract unpaused and the crest id configured, builds the EIP-712 digest of the voucher (to, id, nonce), recovers it with OpenZeppelin ECDSA.recover (line 85) and requires the result to equal the stored authorizedSigner (line 86), then mints one ERC-1155 token to voucher.to. setSigner (lines 96-99) is onlyOwner and writes authorizedSigner; onlyOwner compares owner() with msg.sender, so the owner can rotate by a direct call, before or after migrating. At the block owner() and authorizedSigner() are both 0xfde98e36abdec697d30c8853017715567d08d8c5, an account with no code and nonce 12. paused() is false. No crest was ever set up: the contract emitted only its two deployment logs up to the block (XATU's logs), and configureCrest emits one. crestExists(1..3) is false and totalMinted(1..3) is 0. The contract holds no ETH or priced token; it mints new tokens and escrows nothing.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: claim calls only ECDSA.recover and compares addresses (lines 85-86).
- Ruled out: a direct mint path without a voucher: the contract has no owner mint; _mint is called only in claim (line 90).
- Ruled out: a rated issue: no gas amount is fixed in the code, and nobody acts on a voucher before claim checks it in the same call.
- Ruled out: a dead key: the signer and owner account has no code and has sent 12 transactions.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-27: reviewed again and rewritten from checks that were re-run.

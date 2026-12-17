---
id: contributor-5b30d19f-rotate-signer-before-migrating
format: 2
title: Mint allowlist signer must rotate before moving to real code
status: candidate
severity: INFORMATIONAL
justification: mint compares an ECDSA-recovered address with a stored key that the owner can replace.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  name: Contributor
  code: verified
  code_url: https://etherscan.io/address/0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8#code
  copies: 1
  admin: '0x8aab463c34029a75b4079c74a97f85f5eedda849'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Replace the key with setAllowlistSigningAddress before moving the signer's account to real code.
evidence_level: source
checks:
- id: mint-header
  source: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  file: Contributor.sol
  line: 72
  has: function mint(bytes calldata signature, uint256 community, uint256 quantity)
  says: the declaration of mint
  for:
  - what
- id: mint-guard
  source: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  file: Contributor.sol
  line: 74
  has: requiresAllowlist(signature)
  says: mint carries the requiresAllowlist modifier
  for:
  - what
- id: modifier-body
  source: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  file: EIP712Allowlisting.sol
  lines:
  - 51
  - 71
  has: modifier requiresAllowlist(bytes calldata signature)
  says: 'the whole modifier body: the digest, recover and the comparison'
  for:
  - notes
- id: recover
  source: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  file: EIP712Allowlisting.sol
  line: 68
  has: address recoveredAddress = digest.recover(signature);
  says: the signature is recovered with the ECDSA library's recover
  for:
  - evidence-1
  - justification
  - what
- id: compare
  source: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  file: EIP712Allowlisting.sol
  line: 69
  has: require(recoveredAddress == allowlistSigningKey, "Invalid Signature");
  says: the recovered address is compared with allowlistSigningKey
  for:
  - evidence-1
  - justification
  - what
- id: setter
  source: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  file: EIP712Allowlisting.sol
  line: 47
  has: function setAllowlistSigningAddress(address newSigningKey) public onlyOwner {
  says: the key's setter is guarded by onlyOwner
  for:
  - action
  - justification
  - what
- id: setter-write
  source: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  file: EIP712Allowlisting.sol
  line: 48
  has: allowlistSigningKey = newSigningKey;
  says: the setter writes the key
  for:
  - action
  - what
- id: owner-guard
  source: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  file: Ownable.sol
  line: 51
  has: 'require(owner() == _msgSender(), "Ownable: caller is not the owner");'
  says: the owner check behind onlyOwner
  for:
  - what
- id: key-slot
  storage: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: '0x8aab463c34029a75b4079c74a97f85f5eedda849'
  says: storage slot 5 reads the owner's address
  for:
  - what
- id: owner
  call: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  fn: owner()(address)
  is: '0x8aab463c34029a75b4079c74a97f85f5eedda849'
  says: owner() reads the same address
  for:
  - action
  - what
- id: signer-code
  code: '0x8aab463c34029a75b4079c74a97f85f5eedda849'
  is: empty
  says: that address has no code
  for:
  - action
  - what
- id: signer-nonce
  nonce: '0x8aab463c34029a75b4079c74a97f85f5eedda849'
  is: 3
  says: that address has sent 3 transactions
  for:
  - what
- id: paused
  call: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  fn: paused()(bool)
  is: false
  says: paused() reads false
  for:
  - what
- id: slot-is-key-pass
  call: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  fn: mint(bytes,uint256,uint256)()
  args:
  - '0x8903ed7345e0ac1e7672af156a8de9c2c84a8bec7f0c214133b6bcfc24693aa52fbfbc9263320ed51bb542eb5f648ad7f509d670e47b761774344a7e4bb4b2e21c'
  - '1'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  is: null
  override:
    '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: with slot 5 set to a throwaway key's address, mint passes for that key's signature over the caller
  for:
  - what
- id: slot-is-key-wrong-caller
  call: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  fn: mint(bytes,uint256,uint256)()
  args:
  - '0x8903ed7345e0ac1e7672af156a8de9c2c84a8bec7f0c214133b6bcfc24693aa52fbfbc9263320ed51bb542eb5f648ad7f509d670e47b761774344a7e4bb4b2e21c'
  - '1'
  - '1'
  from: '0x2222222222222222222222222222222222222222'
  reverts_with: Invalid Signature
  override:
    '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  says: the same call from another caller reverts with Invalid Signature
  for:
  - notes
- id: slot-is-key-unset
  call: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  fn: mint(bytes,uint256,uint256)()
  args:
  - '0x8903ed7345e0ac1e7672af156a8de9c2c84a8bec7f0c214133b6bcfc24693aa52fbfbc9263320ed51bb542eb5f648ad7f509d670e47b761774344a7e4bb4b2e21c'
  - '1'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid Signature
  says: without the override the same call reverts with Invalid Signature
  for:
  - notes
- id: stub-signer
  call: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  fn: mint(bytes,uint256,uint256)()
  args:
  - '0x8903ed7345e0ac1e7672af156a8de9c2c84a8bec7f0c214133b6bcfc24693aa52fbfbc9263320ed51bb542eb5f648ad7f509d670e47b761774344a7e4bb4b2e21c'
  - '1'
  - '1'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: Invalid Signature
  override:
    '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000005': '0x000000000000000000000000e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1'
    '0xe1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1e1':
      code: '0x7f1626ba7e0000000000000000000000000000000000000000000000000000000060005260206000f3'
  says: with an ERC-1271-answering address stored as the key, the key's signature still reverts
  for:
  - notes
- id: no-1271-selector
  selector: '0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the contract's runtime code has no ERC-1271 selector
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
- who: r-0x5b30d19f, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-144, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-17 INFORMATIONAL: mint compares an ECDSA-recovered address with a stored key that the owner
    can replace. (candidate); the refuter was agree, with no objections.'
- who: "reader-144"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every sentence is backed: mint-guard/modifier-body/recover/compare show the recovered address is compared with allowlistSigningKey; slot-is-key-pass/unset show slot 5 is that key and key-slot/owner/signer-code/signer-nonce read it as the code-less owner address with 3 txs; setter/setter-write/owner-guard back the owner replacing it; paused false is read; the unread mint limit is a stated open question of a candidate."
  claims: "0865261799e39da195fc133d97558b1f53fc8bf2fc49ad7438bec945516a56c9"
related: []
---

## What happens

mint accepts a signature when ECDSA recovery gives the stored allowlist key. The allowlist key (storage slot 5) reads the owner's address, an account with no code that has sent 3 transactions. paused() reads false. The owner can replace the key with setAllowlistSigningAddress.

## Evidence

- [mint](https://etherscan.io/address/0x5b30d19fe56c809a87d4b9f9bfe1907adb08c1d8#code) compares the ECDSA-recovered address with the stored allowlist key.

## Reviewer notes

### Mechanism

mint-guard and modifier-body: mint runs the requiresAllowlist modifier, which recovers the signer of a digest over the caller (recover) and requires it to equal the stored key (compare). slot-is-key-pass, slot-is-key-wrong-caller and slot-is-key-unset show that slot 5 is that key. setter and owner-guard show who can change it; key-slot and owner show the current key is the owner's address.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: ERC-1271 for a key with code: stub-signer shows the signature still reverts with an ERC-1271-answering address stored; no-1271-selector shows the selector absent; modifier-body is the whole modifier.

### Questions

- The per-address mint limit depends on the caller's balance, which is not read here, so whether a given caller can mint is not established.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

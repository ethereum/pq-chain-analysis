---
id: tokenpaymaster-fb4f3f12-fixed-signer
format: 2
title: TokenPaymaster stops sponsoring operations if its fixed signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: The signer is immutable; if its account takes real code (not an EIP-7702 delegation), sponsored operations
  fail.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  name: TokenPaymaster
  code: verified
  code_url: https://etherscan.io/address/0xfb4f3f12258976395b34304e2bfd76d15e0af44a#code
  copies: 1
  upgradeable: 'no'
  admin: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Deploy a new paymaster with a new signer before the current signer's account takes real code, and move users
  to it.
evidence_level: source
checks:
- id: immutable
  source: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  file: contracts/paymaster/TokenPaymaster.sol
  line: 23
  has: address public immutable verifyingSigner;
  says: verifyingSigner is declared immutable
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  file: contracts/paymaster/TokenPaymaster.sol
  lines:
  - 43
  - 47
  has: verifyingSigner = _verifyingSigner;
  says: the constructor sets verifyingSigner once
  for:
  - action
  - evidence-2
  - justification
  - what
- id: recover
  source: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  file: contracts/paymaster/TokenPaymaster.sol
  lines:
  - 166
  - 169
  has: bool sigValidate = verifyingSigner == getHash(userOp, token, exchangeRate, sigTime) .toEthSignedMessageHash()
    .recover(userOp.paymasterAndData[104:]);
  says: validatePaymasterUserOp recovers the signer from the operation signature with ECDSA and compares it with
    verifyingSigner
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 142
  has: address signer = ecrecover(hash, v, r, s);
  says: OpenZeppelin ECDSA calls ecrecover and treats address(0) as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: throw
  source: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 26
  - 29
  has: 'revert("ECDSA: invalid signature");'
  says: 'a recovery that yields address(0) reverts with ECDSA: invalid signature'
  for:
  - justification
  - what
- id: failed
  source: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  file: contracts/paymaster/TokenPaymaster.sol
  lines:
  - 194
  - 198
  has: return (context, SIG_VALIDATION_FAILED);
  says: a signature that does not match verifyingSigner returns the signature-failed value
  for:
  - what
- id: nosig
  source: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  file: contracts/paymaster/TokenPaymaster.sol
  lines:
  - 201
  - 205
  has: function validatePaymasterUserOpWithoutSig(
  says: a second view function runs the same recovery
  for:
  - notes
- id: nosig2
  source: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  file: contracts/paymaster/TokenPaymaster.sol
  lines:
  - 222
  - 224
  has: if (sigValidate) { // do nothing }
  says: the second function ignores the check and returns sigTime
  for:
  - notes
- id: ipaymaster
  source: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  file: contracts/@eth-infinitism-v0.6/interfaces/IPaymaster.sol
  line: 36
  has: function validatePaymasterUserOp(UserOperation calldata userOp, bytes32 userOpHash, uint256 maxCost)
  says: the paymaster interface the EntryPoint calls declares only validatePaymasterUserOp and postOp
  for:
  - notes
- id: withdraw
  source: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  file: contracts/paymaster/TokenPaymaster.sol
  lines:
  - 247
  - 254
  has: external onlyOwner onlyWhitelisted(withdrawAddress)
  says: withdrawERC20 is owner-only and pays a whitelisted address
  for:
  - notes
- id: callrevert
  call: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  fn: validatePaymasterUserOp((address,uint256,bytes,bytes,uint256,uint256,uint256,uint256,uint256,bytes,bytes),bytes32,uint256)(bytes,uint256)
  args:
  - - '0x0000000000000000000000000000000000000001'
    - 0
    - 0x
    - 0x
    - 0
    - 0
    - 0
    - 0
    - 0
    - '0xfb4f3f12258976395b34304e2bfd76d15e0af44a000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b'
    - 0x
  - '0x0000000000000000000000000000000000000000000000000000000000000001'
  - 0
  reverts_with: 'ECDSA: invalid signature'
  says: 'a 65-byte signature that recovers to address(0) makes validatePaymasterUserOp revert with ECDSA: invalid
    signature at the block'
  for:
  - evidence-3
  - what
- id: signer
  call: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  fn: verifyingSigner()(address)
  is: '0x241A4E0b1b1c9248BFDAe99D08A21b803B026b11'
  says: the verifying signer at the block is 0x241A4E0b1b1c9248BFDAe99D08A21b803B026b11
  for:
  - what
- id: signercode
  code: '0x241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  is: empty
  bytes: 0
  says: the signer's account has no code at the block
  for:
  - what
- id: ep
  call: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  fn: isSupportedEntryPoint(address)(bool)
  args:
  - '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  is: true
  says: the paymaster supports EntryPoint v0.6 at the block
  for:
  - evidence-3
  - what
- id: upgrade
  selector: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  fn: upgradeTo(address)
  absent: true
  says: no upgradeTo selector is in the runtime code
  for:
  - action
  - evidence-2
  - what
- id: nosetter
  selector: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  fn: setVerifyingSigner(address)
  absent: true
  says: no setVerifyingSigner selector is in the runtime code
  for:
  - action
  - evidence-2
  - what
- id: embedded
  bytecode: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  has: 241a4e0b1b1c9248bfdae99d08a21b803b026b11
  says: the verifying signer address is embedded in the deployed runtime code
  for:
  - notes
- id: owner
  call: '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  fn: owner()(address)
  is: '0xA07Ae4BDFA7ba8BC0e8a8525bCC768300a8970BB'
  says: the owner at the block is 0xA07Ae4BDFA7ba8BC0e8a8525bCC768300a8970BB
  for:
  - notes
- id: ownercode
  code: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: empty
  bytes: 0
  says: the owner is an account with no code at the block
  for:
  - notes
- id: deposit
  call: '0x5ff137d4b0fdcd49dca30c7cf57e578a026d2789'
  fn: balanceOf(address)(uint256)
  args:
  - '0xfb4f3f12258976395b34304e2bfd76d15e0af44a'
  is: 0
  says: the paymaster has no deposit in EntryPoint v0.6 at the block
  for:
  - notes
- id: signernonce
  nonce: '0x241a4e0b1b1c9248bfdae99d08a21b803b026b11'
  is: 0
  says: the signer's account has nonce 0 at the block
  for:
  - notes
- id: ownernonce
  nonce: '0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb'
  is: 60
  says: the owner's account has nonce 60 at the block
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-fb4f3f12, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: refuted
  note: 'disagree: unfixed: should be third-party, not no-vouch; the sponsored users lose and submit the paymaster''s
    signature, so they cannot make the signer''s account vouch, and the signer is fixed in code with no upgrade
    path (patterns.md PQ-17, owner rulings of 2026-12-19 #3442/#3437; AGENTS.md table).; what-2: ''the signer is
    not the transaction sender, so no vouch helps'' is the wrong reason; under the amended text the vouch does not
    require the signer to be the sender, only the signer''s own code to run first, (the card was edited after this
    answer)'
- who: reader-179, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: TokenPaymaster (verified source, not a proxy, no upgrade): validatePaymasterUserOp recovers the
    signer from paymasterAndData with OpenZeppelin ECDSA and compares it with the immutable verifyingSigner 0x241a...6b11
    (EOA, nonce 0); no setter; OpenZeppelin reverts ECDSA: invalid signature when ecrecover returns address(0),
    so once the signer takes real code, sponsorship reverts for every operation. Sponsored users submit the paymaster''s
    signature and cannot make the signer''s account vouch; the signer is fixed in code with no upgrade path. Moved
    from rotate-signer-before-migrating to fixed-signer, PQ-17 INFORMATIONAL, impact liveness, unfixed: third-party;
    holds 0 ETH and no priced tokens and no EntryPoint deposit. Refuter agreed on the finding but objected to unfixed:
    no-vouch and to the what-2 reason (the signer need not be the sender): reader changed unfixed to third-party
    and rewrote what-2 and mechanism to say sponsored users submit the signature and cannot make the signer vouch;
    resubmitted ACCEPTED.'
- who: "reader-179"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: validatePaymasterUserOp recovers the signer from paymasterAndData and requires immutable verifyingSigner; ECDSA reverts on address(0); no setter or upgrade; sponsored users submit the signature and cannot make the signer vouch (third-party)."
  claims: "95305ac6a14e34df3df22774999c5126ce921fea5e490537aa763c2d8299cb22"
related: []
---

## What happens

This paymaster sponsors EntryPoint v0.6 operations when ECDSA recovery matches its verifying signer; nothing replaces it. If that account takes real code, recovery returns nothing and validation reverts; sponsored users submit its signature and cannot make its account vouch; operations fail.

## Evidence

- [TokenPaymaster](https://etherscan.io/address/0xfb4f3f12258976395b34304e2bfd76d15e0af44a#code) recovers the signer from the operation data with ECDSA and compares it with the immutable verifying signer.
- The [source](https://etherscan.io/address/0xfb4f3f12258976395b34304e2bfd76d15e0af44a#code) declares verifyingSigner immutable and sets it in the constructor; the deployed code has no setVerifyingSigner or upgradeTo selector.
- A [call](https://etherscan.io/address/0xfb4f3f12258976395b34304e2bfd76d15e0af44a#code) whose signature recovers to zero reverts with ECDSA: invalid signature, and the contract lists EntryPoint v0.6 as a supported entry point.

## Reviewer notes

### Mechanism

TokenPaymaster is an ERC-4337 v0.6 paymaster. validatePaymasterUserOp (TokenPaymaster.sol lines 157-199) reads token, exchangeRate and sigTime from paymasterAndData, hashes the operation with them (getHash, lines 123-151), and recovers the signer from paymasterAndData[104:] with OpenZeppelin ECDSA (lines 166-169). It returns sigTime when the recovered address equals verifyingSigner (lines 194-195) and SIG_VALIDATION_FAILED = 1 otherwise (lines 196-198). verifyingSigner is immutable (line 23), assigned only in the constructor (lines 43-47); the contract is not a proxy and the source has no setter, so only a new deployment replaces it. OpenZeppelin ECDSA.tryRecover calls ecrecover (ECDSA.sol line 139) and returns InvalidSignature when it yields address(0) (lines 140-141); recover then reverts 'ECDSA: invalid signature' (lines 26-27). Under the amended EIP-8151 ecrecover returns nothing for an account with real code (an EIP-7702 delegation still recovers), so once the verifyingSigner's account has real code, validatePaymasterUserOp reverts. The EntryPoint calls this validation in a bundler's handleOps transaction; sponsored users submit the signer's signature and cannot make its account vouch (unfixed: third-party).

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: Replacing the signer: verifyingSigner is immutable and assigned only in the constructor; the verified source has no setter, and setVerifyingSigner(address) is absent from the deployed code.
- Ruled out: An upgrade: the address is not a proxy, its code has no DELEGATECALL, and upgradeTo(address) is absent.
- Ruled out: A signature-free path: validatePaymasterUserOpWithoutSig runs the same recovery, ignores the result and returns sigTime, but it is a view function outside the IPaymaster interface the EntryPoint calls, so it cannot sponsor an operation.
- Ruled out: The signer's account at the block: 0x241a4e0b1b1c9248bfdae99d08a21b803b026b11 has no code and nonce 0 (an EOA); a 7702 delegation would still recover, so only real code at that account breaks it.
- Ruled out: Who holds the signer key: neither the source nor the chain shows it; the owner is an EOA (0xa07ae4bdfa7ba8bc0e8a8525bcc768300a8970bb, nonce 60). The action is addressed to the team that can deploy a replacement.
- Ruled out: Value at stake: the address holds 0 ETH and no priced tokens at the block and has no EntryPoint deposit; the owner's withdraw functions move any ERC-20 balance or deposit out. Nothing is locked; the effect is loss of service.
- Ruled out: Gas: the contract gives ecrecover no fixed gas amount; the failure under EIP-8151 is the empty recovery, not gas. The dossier holds no replay of a real transaction, so no sender-gas-limits card is proposed.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.

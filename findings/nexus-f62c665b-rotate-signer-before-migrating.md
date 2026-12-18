---
id: nexus-f62c665b-rotate-signer-before-migrating
format: 2
title: Stored owner key stops authorizing this account once that key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the stored owner key's account takes real code; an EIP-7702 delegation keeps working.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf62c665b1f603f1769db1af1e6795f9617a14b66'
  name: Nexus
  code: verified
  code_url: https://etherscan.io/address/0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a#code
  proxy_of: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  copies: 44187
  family: 4eea404f9f4884a4e1ff006dad6ccaf4
  upgradeable: 'yes'
value:
  usd: 1001
  whose: users
  basis: held
activity: {}
impact: funds-locked
unfixed: no-vouch
action: Give the stored owner account an EIP-7702 delegation before it takes real code, or move the funds out while
  validation still works.
evidence_level: source
checks:
- id: code-proxy
  code: '0xf62c665b1f603f1769db1af1e6795f9617a14b66'
  is: contract
  bytes: 107
  says: the account's code is a 107-byte contract, not an EIP-7702 delegation
  for:
  - notes
- id: accountid
  call: '0xf62c665b1f603f1769db1af1e6795f9617a14b66'
  fn: accountId()(string)
  is: biconomy.nexus.1.2.0
  says: the account runs Biconomy Nexus 1.2.0
  for:
  - notes
- id: default-validator
  bytecode: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  has: 7f000000000000000000000000b46b4773c5f53ff941533f5dfeffd0713f5f9f8e
  says: the implementation's code holds the default validator as a 32-byte constant
  for:
  - what
- id: n-validate
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/Nexus.sol
  line: 141
  has: validationData = IValidator(validator).validateUserOp(userOp, userOpHash);
  says: the account hands each entry-point operation to the validator its nonce names
  for:
  - what
- id: n-default
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/ModuleManager.sol
  line: 645
  has: return _DEFAULT_VALIDATOR;
  says: a nonce that names no validator selects the default validator
  for:
  - what
- id: v-userop
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidator.sol
  lines:
  - 55
  - 58
  has: bool isValid = _isSignatureValid(signer, _userOp.sender, sigData.validUntil, sigData.validAfter);
  says: the default validator's user-operation check runs the base verification and the owner comparison
  for:
  - what
- id: v-recover
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  line: 203
  has: signer = ECDSA.recover(ethSignedMessageHash, sigData.signature);
  says: the validator recovers each signature with plain ECDSA
  for:
  - evidence-1
  - what
- id: v-compare
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  line: 244
  has: return signer == _accountOwners[sender] && isValid;
  says: the recovered address must equal the owner stored for the account
  for:
  - evidence-1
  - what
- id: owner-stored
  call: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  fn: getAccountOwner(address)(address)
  args:
  - '0xf62c665b1f603f1769db1af1e6795f9617a14b66'
  is: '0xc540109685a3b01669515bef7797b06603906118'
  says: the owner stored for this account is 0xc540109685a3b01669515bef7797b06603906118
  for:
  - what
  - whose
- id: owner-eoa
  code: '0xc540109685a3b01669515bef7797b06603906118'
  is: empty
  says: the stored owner key's account has no code at the block
  for:
  - what
- id: owner-live
  nonce: '0xc540109685a3b01669515bef7797b06603906118'
  min: 1
  says: the stored owner key's account has sent transactions
  for:
  - whose
- id: v-branch
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  lines:
  - 172
  - 173
  has: if (owner.code.length == 0 || _is7702Account(owner.code)) { return _processECDSASignature(sigData);
  says: an owner with no code or with an EIP-7702 delegation takes the plain ECDSA path
  for:
  - action
  - justification
  - what
- id: v-erc1271
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  line: 186
  has: try IERC1271(owner).isValidSignature(messageHash, sigData.signature) returns (bytes4 result) {
  says: when the stored owner holds real code, the validator asks that code through the signature standard
  for:
  - evidence-2
  - what
- id: v-notsigner
  source: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  file: src/validators/SuperValidatorBase.sol
  line: 192
  has: revert NOT_EIP1271_SIGNER();
  says: the validator fails the check when the owner's code does not answer
  for:
  - evidence-2
  - what
- id: n-execute
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/Nexus.sol
  line: 149
  has: function execute(ExecutionMode mode, bytes calldata executionCalldata) external payable onlyEntryPoint withHook
    {
  says: the account's execution function runs only for the entry point
  for:
  - action
  - what
- id: n-entrypoint
  source: '0xa3aa31f8d4da6005aafb0d61e5012a64d15f5b3a'
  file: contracts/base/BaseAccount.sol
  line: 44
  has: require(msg.sender == _ENTRYPOINT, AccountAccessUnauthorized());
  says: the entry-point guard refuses every other caller
  for:
  - what
- id: nonce-used
  call: '0x0000000071727de22e5e9d8baf0edac6f37da032'
  fn: getNonce(address,uint192)(uint256)
  args:
  - '0xf62c665b1f603f1769db1af1e6795f9617a14b66'
  - 0
  is: 1
  says: one user operation of this account had been mined at the block
  for:
  - action
- id: dest-owner
  call: '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  fn: getAccountOwner(address)(address)
  args:
  - '0xf62c665b1f603f1769db1af1e6795f9617a14b66'
  is: '0xc540109685a3b01669515bef7797b06603906118'
  says: the other installed validator stores the same owner for the bridged path
  for:
  - what
- id: dest-path
  source: '0xadeff5a0684392c4c273a9c638d1db8c5dfd0098'
  file: src/validators/SuperDestinationValidator.sol
  line: 53
  has: (address signer,) = _createLeafAndVerifyProofAndSignature(sender, sigData, destinationData);
  says: the bridged-path signature check runs the same base verification
  for:
  - what
- id: dest-exec
  bytecode: '0x6ac58e854798d4aae5989b18ad5a1c0ff17817ef'
  has: adeff5a0684392c4c273a9c638d1db8c5dfd0098
  says: the bridged executor holds the installed destination validator as its signature checker
  for:
  - what
- id: init
  call: '0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e'
  fn: isInitialized(address)(bool)
  args:
  - '0xf62c665b1f603f1769db1af1e6795f9617a14b66'
  is: true
  says: the default validator has this account registered
  for:
  - notes
- id: usdc
  call: '0xa0b86991c6218b36c1d19d4a2e9eb0ce3606eb48'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf62c665b1f603f1769db1af1e6795f9617a14b66'
  is: '1001395436'
  says: the account holds 1,001.40 USDC
  for:
  - evidence-3
  - what
  - whose
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: ecrecover fails for an account with real code, an EIP-7702 delegation still recovers, and an account's own
    code can vouch for one signature
  for:
  - action
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "reader-167"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: The card is a sound migration notice. All 23 re-run checks match their says and the header facts re-read clean, including the USDC balance my own gateway reads confirm (1001395436). The mechanism is read end to end: the 107-byte initialized proxy, the immutable default SuperValidator plus the installed SuperDestinationValidator both ending in the stored-owner comparison for owner 0xc5401096 (a plain wallet with no code, my reads on both validators), all fund paths ending in that owner, and entry-point-only execute. The corrected unfixed no-vouch line is right: for a real-code owner the validator leaves the plain-ECDSA branch (lines 172-173) and asks the code through ERC-1271, so the amendment's vouch never enters, while a 7702-delegated owner keeps plain ECDSA. INFORMATIONAL funds-locked follows the migration-notice rubric, and the note correctly keeps this a per-address card despite the 44,187-copy family."
  claims: "ac978606b176440e5fa9b4b9ff3dc507a6ffab0a7e47d785a2e16e7168be87b4"
related: []
---

## What happens

Funds leave this account only through signatures checked against one stored owner key. The check recovers each signature with plain ECDSA and accepts only that key. If that key's account takes real code, the check fails unless that code answers a signature question, locking the 1,001.40 USDC here.

## Evidence

- The [validator's code](https://etherscan.io/address/0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e#code) recovers every signature with plain ECDSA and accepts only the stored owner.
- With an owner that holds real code it [asks that code](https://etherscan.io/address/0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e#code) and fails when it does not answer.
- This [account](https://etherscan.io/address/0xf62c665b1f603f1769db1af1e6795f9617a14b66) holds 1,001.40 USDC behind that check.

## Reviewer notes

### Mechanism

This address is a 107-byte EIP-1967 proxy, not a delegated EOA. A user operation reaches Nexus line 141, which takes the validator from the operation's nonce and, when that field is zero, the default validator (ModuleManager line 645); the code holds 0xb46b4773c5f53ff941533f5dfeffd0713f5f9f8e as that constant. SuperValidator.validateUserOp (line 55) calls the base's verification, which reads the owner stored for the account and, while that owner has no code, recovers the signature with ECDSA (line 203) and requires the recovered address to equal the stored owner (line 244). Both installed validators store the same owner, 0xc540109685A3B01669515BeF7797b06603906118, an EOA that has sent transactions. The second validator (0xadeff5a0684392c4c273a9c638d1db8c5dfd0098) serves the bridged path only: its executor (0x6ac58e854798D4aae5989B18ad5a1C0fF17817EF) reverts unless isValidDestinationSignature passes, and that check ends in the same recovery and owner comparison. The other executor accepts calls only from the account itself, and Nexus.execute is onlyEntryPoint (BaseAccount line 44), so no path moves funds without passing one of these checks. When the stored owner's account takes real code that is not an EIP-7702 delegation, the base calls IERC1271(owner).isValidSignature instead and reverts NOT_EIP1271_SIGNER unless that code answers; under EIP-8151 ecrecover no longer returns for accounts with real code, while an account's own code can vouch for one signature it signed.

### Checks

- Header facts: this address alone, at block 26,438,999; 44,187 addresses run this code.
- Ruled out: The row arrived as a copy of the 7702 own-key card: this address is a proxy contract, not a delegated EOA, and the 44,187-copy count belongs to the study's delegation family, not to proxy deployments of this implementation.
- Ruled out: The bridged-execution executor could have moved funds without the owner: it reverts on any signature the destination validator rejects (line 123), and both validators store the same owner.
- Ruled out: The owner's account taking an EIP-7702 delegation keeps validation on the plain path: the base treats delegated code as codeless (line 172), and the change still recovers delegated accounts.
- Ruled out: the amended text's vouch: for a real-code owner the validator leaves the plain-ECDSA branch (lines 172-173) and asks the code through ERC-1271, so a vouch in transient storage never enters the check; an EIP-7702 delegation on the owner keeps plain ECDSA, but real code does not recover at all.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-18: reviewed again and rewritten from checks that were re-run.

---
id: nativepaymaster-9f921572-fixed-signer
format: 2
title: Paymaster stops sponsoring if its fixed signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signing key's account takes real code; the team can deploy a paymaster with a
  new key first.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  name: NativePaymaster
  code: verified
  code_url: https://etherscan.io/address/0x9f921572543e880ee62cdae289bda63c06e8fdc6#code
  copies: 1
  upgradeable: 'no'
  admin: '0x4e1fd68d9a41a52ab757c6f73b312979209069fd'
value:
  usd: 0
  whose: operator
  basis: held
activity: {}
impact: liveness
unfixed: no-vouch
action: Deploy a new paymaster with a fresh signing key and move the signing service to it before the current key's
  account takes real code.
evidence_level: source
checks:
- id: recover
  source: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  file: contracts/samples/NativePaymaster.sol
  line: 79
  has: if (verifyingSigner != ECDSA.recover(hash, signature)) {
  says: the recovered address must equal verifyingSigner
  for:
  - evidence-1
  - what
- id: reject
  source: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  file: contracts/samples/NativePaymaster.sol
  line: 80
  has: return ("", _packValidationData(true, validUntil, validAfter));
  says: a mismatch returns a failed validation, so the operation is not sponsored
  for:
  - evidence-1
  - what
- id: immutable
  source: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  file: contracts/samples/NativePaymaster.sol
  line: 15
  has: address public immutable verifyingSigner;
  says: the signing key is an immutable, fixed in the deployed code
  for:
  - action
  - evidence-1
  - evidence-2
  - justification
  - what
- id: ctor
  source: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  file: contracts/samples/NativePaymaster.sol
  line: 32
  has: verifyingSigner = _verifyingSigner;
  says: the key is set once, in the constructor
  for:
  - action
  - what
- id: offchain
  source: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  file: contracts/samples/NativePaymaster.sol
  line: 37
  has: this method is called by the off-chain service, to sign the request.
  says: an off-chain signing service run for the paymaster holds the key
  for:
  - action
- id: ozzero
  source: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  file: node_modules/@openzeppelin/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 143
  - 144
  has: return (address(0), RecoverError.InvalidSignature, bytes32(0));
  says: an empty recovery is an invalid signature, never a match
  for:
  - what
- id: entry
  source: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  file: contracts/core/BasePaymaster.sol
  lines:
  - 44
  - 45
  has: _requireFromEntryPoint();
  says: validation runs only when the entry point calls it
  for:
  - what
- id: entrygate
  source: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  file: contracts/core/BasePaymaster.sol
  line: 145
  has: require(msg.sender == address(entryPoint), "Sender not EntryPoint");
  says: only the entry point may call validatePaymasterUserOp
  for:
  - what
- id: signer
  call: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  fn: verifyingSigner()(address)
  is: '0x984809aab87a1f5832bdbe52ce5e34bfda6b4d4e'
  says: the signing key the paymaster trusts
  for:
  - evidence-2
- id: signercode
  code: '0x984809aab87a1f5832bdbe52ce5e34bfda6b4d4e'
  is: empty
  says: the signing key's account has no code at the block, so it signs today
  for:
  - evidence-2
  - justification
- id: deposit
  call: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  fn: getDeposit()(uint256)
  is: '23298886479138602'
  says: the paymaster's own deposit at the entry point, about 0.0233 ETH
  for:
  - evidence-3
  - whose
- id: withdraw
  source: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  file: contracts/core/BasePaymaster.sol
  line: 104
  has: function withdrawTo(address payable withdrawAddress, uint256 amount) public onlyOwner {
  says: the owner withdraws the deposit to any address, with no signature from the signing key
  for:
  - evidence-3
  - whose
- id: owner
  call: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  fn: owner()(address)
  is: '0x4e1fd68d9a41a52ab757c6f73b312979209069fd'
  says: the owner, a different account from the signing key
  for:
  - evidence-3
  - whose
- id: signer-no-setverifying
  selector: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  fn: setVerifyingSigner(address)
  absent: true
  says: no setVerifyingSigner function
  for:
  - notes
- id: signer-no-setsigner
  selector: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  fn: setSigner(address)
  absent: true
  says: no setSigner function
  for:
  - notes
- id: signer-setter-refused
  call: '0x9f921572543e880ee62cdae289bda63c06e8fdc6'
  fn: setVerifyingSigner(address)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  from: '0x4e1fd68d9a41a52ab757c6f73b312979209069fd'
  reverts: true
  says: 'a setVerifyingSigner call by the owner reverts: no such function'
  for:
  - notes
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-20
  by: ai-assisted
  verdict: reported
reviews:
- who: r-0x9f921572, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection (the card was edited after this answer)
- who: reader-197, the reader who settled the row (also its author)
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: NativePaymaster sponsors user operations only when its validation recovers verifyingSigner, an immutable.
    Kept as PQ-17 fixed-signer, INFORMATIONAL, impact liveness, unfixed no-vouch: the check runs inside the entry
    point''s validation of a bundle a bundler sends, where the signer''s code cannot run first (AGENTS.md table;
    lead''s reading of 2026-12-21 on #209, point 2). Corrected by the reader on a first verifier''s rejection: the
    author''s notes conceded the signer could vouch if it sent an earlier operation in the same bundle; that concession
    is removed, and a fresh check accepted the card. The refuter agreed.'
- who: "reader-197"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: NativePaymaster.sol:15,32,79-80 compares ECDSA.recover with an immutable signer (no setter, not a proxy); signer has no code, entryPoint() reads v0.7; no-vouch matches the bundler example in rules"
  claims: "01124a1a10f946a0d57f8d5e3814f19eb0ac33ec517d1e81edb8b902c91c931c"
- who: "CPerezz:census-01a28342-StampD, Claude"
  date: 2026-12-27
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: no-vouch stands: verifyingSigner is an immutable set in the constructor; no setter and not a proxy; the owner's setVerifyingSigner call reverts; the key checked in entry-point validation."
  claims: "851eed246b9ddf1c886ffa4b232a35a1fc33b413ee39b346221de1d8322e1f10"
related: []
---

## What happens

Gas is sponsored only for operations signed with ECDSA by one key fixed at deployment. If that key's account takes real code, sponsorship stops until a new paymaster is deployed; an EIP-7702 delegation keeps working. The check runs in the entry point's validation, before the key's code can vouch.

## Evidence

- [_validatePaymasterUserOp](https://etherscan.io/address/0x9f921572543e880ee62cdae289bda63c06e8fdc6#code) recovers the signature with ECDSA and refuses the operation unless it equals the immutable verifyingSigner.
- The [signing key](https://etherscan.io/address/0x984809aab87a1f5832bdbe52ce5e34bfda6b4d4e) is an account without code today; no function or upgrade can replace it.
- The paymaster's deposit of 0.0233 ETH at the entry point stays withdrawable by the [owner](https://etherscan.io/address/0x4e1fd68d9a41a52ab757c6f73b312979209069fd).

## Reviewer notes

### Mechanism

The entry point (v0.7 at 0x0000000071727De22E5E9d8BAf0edAc6f37da032, read from entryPoint()) calls validatePaymasterUserOp, which accepts only the entry point as caller (BasePaymaster.sol lines 44-45, 145). _validatePaymasterUserOp (NativePaymaster.sol lines 67-91) parses validUntil, validAfter, chargeAmount and the signature from paymasterAndData, hashes the operation with getHash (lines 42-65: sender, nonce, initCode, callData, gas fields, chain id, this address, the window and the charge) under the Ethereum signed-message prefix, and compares OpenZeppelin 5.0 ECDSA.recover with verifyingSigner (line 79). A mismatch returns a failed validation (line 80). verifyingSigner is an immutable set in the constructor (lines 15, 32); the contract has no setter and is not a proxy. Under EIP-8151 a recovery for an account with real code returns nothing; OpenZeppelin's tryRecover turns a zero address into InvalidSignature and recover reverts (ECDSA.sol lines 143-144), so validation reverts and no operation is sponsored. The comment at line 37 says an off-chain service signs the requests.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the only check is ECDSA.recover against verifyingSigner (line 79).
- Ruled out: a replaceable key: verifyingSigner is immutable (line 15), set once in the constructor (line 32); the contract is not a proxy and has no upgrade function (header facts).
- Ruled out: a direct path for the key's holder: sponsorship happens only inside validatePaymasterUserOp, which only the entry point may call (BasePaymaster.sol line 145); the owner functions do not sponsor operations.
- Ruled out: an empty answer taken for a match: verifyingSigner is a nonzero account and OpenZeppelin 5.0 reverts on a zero recovery (ECDSA.sol lines 143-144).
- Ruled out: coverage by the amended vouch: the signature arrives in paymasterAndData of a user operation that a bundler submits, and the paymaster's validation runs in the entry point's validation loop, where no code of the signing key runs first; users and bundlers cannot make it vouch (no-vouch, as for any ERC-4337 validation in the lead's reading of 2026-12-21 on #209).
- Ruled out: a code-size gate on a withdrawal: none; recoverStuckETH sends the contract's ETH to verifyingSigner by a call with all gas (lines 145-150), and withdrawTo pays the deposit to any address the owner names.
- Ruled out: a gas amount fixed in the code: the recovery uses the precompile with all remaining gas; the paymaster verification gas is chosen per operation by the signing service, and the dossier lists no replay of this address, so no gas-limit finding is cited.

### History

- 2026-12-20: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-27: no-vouch stands (#5704): the key is fixed in code; no function or upgrade replaces it.

---
id: amtmanager-1589e52f-rotate-signer-before-migrating
format: 2
title: AMT conversions stop if the stored signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the signer's account takes real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x1589e52f36eaad35c3eded79fca83959bb841f57'
  name: AMTManager
  code: verified
  code_url: https://etherscan.io/address/0x1589e52f36eaad35c3eded79fca83959bb841f57#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 9
impact: liveness
action: Set a new signer with setSigner before the current signer's account takes real code; an EIP-7702 delegation
  keeps working.
evidence_level: source
checks:
- id: recover
  source: '0x1589e52f36eaad35c3eded79fca83959bb841f57'
  file: contracts/AMTConverter/AMTConverter.sol
  lines:
  - 19
  - 25
  has: ).toEthSignedMessageHash().recover(_signature);
  says: the recipient, the amount and the nonce are hashed as a signed message and recovered with ECDSA
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0x1589e52f36eaad35c3eded79fca83959bb841f57'
  file: contracts/AMTConverter/AMTConverter.sol
  line: 26
  has: require(recoveredAddress == signer, "Invalid Signature");
  says: the recovered address must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: credit
  source: '0x1589e52f36eaad35c3eded79fca83959bb841f57'
  file: contracts/AMTConverter/AMTConverter.sol
  lines:
  - 33
  - 39
  has: amtManager.add(_to, _value);
  says: a valid signature credits the amount to the recipient in the stored AMT manager
  for:
  - what
- id: setsigner
  source: '0x1589e52f36eaad35c3eded79fca83959bb841f57'
  file: contracts/AMTConverter/AMTConverter.sol
  lines:
  - 40
  - 42
  has: function setSigner(address _value) external onlyRole(ADMIN) { signer = _value; }
  says: a holder of the ADMIN role replaces the stored signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: adminrole
  source: '0x1589e52f36eaad35c3eded79fca83959bb841f57'
  file: contracts/AMTConverter/AMTConverter.sol
  line: 31
  has: _grantRole(ADMIN, msg.sender);
  says: the constructor grants the ADMIN role to the deployer
  for:
  - evidence-2
- id: addguard
  source: '0x42c5023d0f9843c0bf93e324a907c61460eb024a'
  file: contracts/AMTManager/AMTManager.sol
  lines:
  - 25
  - 31
  has: ) external onlyRole(AMT_ADD_OPERATOR) { amt[to] += value;
  says: the AMT manager lets only holders of its AMT_ADD_OPERATOR role call add
  for:
  - what
- id: admin
  call: '0x1589e52f36eaad35c3eded79fca83959bb841f57'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x41444d494e000000000000000000000000000000000000000000000000000000'
  - '0xe31fd6cd27599946b9dc44839157fc1f8d9b3929'
  is: true
  says: the deployer still holds the ADMIN role that can call setSigner
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  storage: '0x1589e52f36eaad35c3eded79fca83959bb841f57'
  slot: '0x1'
  is: '0x00000000000000000000000053236f50c609140af01a9ebdd160aa9e17913cd7'
  says: the stored signer (slot 1) is the key the signatures must recover to
  for:
  - evidence-1
  - what
- id: signer-code
  code: '0x53236f50c609140af01a9ebdd160aa9e17913cd7'
  is: empty
  says: the signer recovered in real conversions has no code at the block, so its signatures count today
  for:
  - evidence-1
- id: manager
  call: '0x1589e52f36eaad35c3eded79fca83959bb841f57'
  fn: amtManager()(address)
  is: '0x42c5023d0f9843c0bf93e324a907c61460eb024a'
  says: the AMT manager contract that a valid signature credits
  for:
  - what
- id: addrole
  call: '0x42c5023d0f9843c0bf93e324a907c61460eb024a'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x414d545f4144445f4f50455241544f5200000000000000000000000000000000'
  - '0x1589e52f36eaad35c3eded79fca83959bb841f57'
  is: true
  says: this converter holds the AMT manager's AMT_ADD_OPERATOR role, so its conversions credit AMT
  for:
  - what
- id: lasttx
  tx: '0xfcadea8fb22e9151228661fe582705180f2ce8c46305f5168dec16fbd387cda7'
  to: '0x1589e52f36eaad35c3eded79fca83959bb841f57'
  ok: true
  says: a transaction to this contract succeeded at block 26,341,891
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-1589e52f, the row's refuter
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: AMT converter: conversions need an ECDSA signature from the stored signer, which the ADMIN role,
    held by an account without code, replaces with setSigner; the converter holds the manager''s add role, so the
    path is live. Re-rated from LOW to INFORMATIONAL (PQ-17), a migration notice; confirmed. The refuter agreed
    after one read; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: convertWithSignature requires ECDSA recover == stored signer (recover, ecdsa); setSigner is ADMIN-only and the admin holds the role (setsigner, adminrole, admin); live (lasttx, addguard)"
  claims: "f23d9c6d98b9df472db3e9c549be2936214d18c6fb7fd69ab51894a2718917e1"
related: []
---

## What happens

This contract credits AMT in its manager contract when the stored signer signs the recipient, the amount and a running nonce with ECDSA. If the signer's account takes real code, conversions stop until the admin sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [convertWithSignature](https://etherscan.io/address/0x1589e52f36eaad35c3eded79fca83959bb841f57#code) recovers the signature with ECDSA and requires the stored signer.
- [setSigner](https://etherscan.io/address/0x1589e52f36eaad35c3eded79fca83959bb841f57#code) replaces the signer; the [admin](https://etherscan.io/address/0xe31fd6cd27599946b9dc44839157fc1f8d9b3929) holds the role that calls it.
- The contract is in use: a [transaction](https://etherscan.io/tx/0xfcadea8fb22e9151228661fe582705180f2ce8c46305f5168dec16fbd387cda7) to it succeeded at block 26,341,891.

## Reviewer notes

### Mechanism

convertWithSignature (lines 18-39) hashes the recipient, the amount and the contract's running nonce, wraps it as an Ethereum signed message, recovers the signer with OpenZeppelin ECDSA (v4.7.3) and requires it to equal the private stored signer (storage slot 1, 0x5323...3cd7 at the block, an account with no code). It then calls add on the stored amtManager (0x42c5...024a at the block), emits ConvertedAMT and increments the nonce. The manager's add is onlyRole(AMT_ADD_OPERATOR) (its lines 25-31); that role's admin there is the manager's ADMIN role, and this converter holds AMT_ADD_OPERATOR at the block (hasRole read true), so the path is live. setSigner (lines 40-42) and setAmtManager are onlyRole(ADMIN). The constructor grants ADMIN to the deployer only (line 31); no role admin is set, so ADMIN's admin is DEFAULT_ADMIN_ROLE, which nobody was granted: ADMIN can be renounced but not granted again. The deployer 0xe31f...3929 holds ADMIN at the block (hasRole read true). Under EIP-8151 a signer whose account takes real code recovers to nothing, the require fails with Invalid Signature, and no conversion goes through until the admin sets another signer.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: the modifier only compares the ECDSA recovery with the stored signer (lines 18-28), and OpenZeppelin ECDSA v4.7.3 has no isValidSignature call.
- Ruled out: a gas amount fixed in the code: the recovery is a staticcall to the precompile with all remaining gas (runtime code: PUSH1 1, GAS, STATICCALL), so nothing breaks with nobody migrating.
- Ruled out: a direct path: no function credits AMT without the signature; the admin can only replace the signer or the manager.
- Ruled out: a signature another party holds and acted on: each signature is used in the same call that credits it, so this is a notice, not a rated finding.
- Ruled out: a transaction of this address that fails on its sender's gas limit under EIP-8151 is a separate row of this address (sender-gas-limits) and is not folded into this notice.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-13: reviewed again and rewritten from checks that were re-run.

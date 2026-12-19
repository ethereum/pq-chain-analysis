---
id: facetethscriptionbridgev6-2cdb0e0c-rotate-signer-before-migrating
format: 2
title: Facet ethscription bridge stops if its signer's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code; the admin can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2cdb0e0ce0ceee4c788f243698694d241df1655d'
  name: FacetEthscriptionBridgeV6
  project: facet
  code: verified
  code_url: https://etherscan.io/address/0x9b68539cea9c680775e6c6f93841112d4c38d92a#code
  proxy_of: '0x9b68539cea9c680775e6c6f93841112d4c38d92a'
  copies: 3
  family: 34e2135e654d783563d3de58de722d1a
  upgradeable: 'yes'
  admin: '0x10d53eb2d7473860d73600e05c0e285692bcee61'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 17
impact: liveness
action: Call setSigner from the admin Safe with a new key before the current signer's account takes real code.
evidence_level: executed
checks:
- id: ecdsa-w
  source: '0x9b68539cea9c680775e6c6f93841112d4c38d92a'
  file: src/FacetEthscriptionBridgeV6.sol
  line: 102
  has: address signer = hashedMessage.recoverCalldata(req.signature);
  says: withdraw recovers the signer of the request with ECDSA
  for:
  - evidence-1
  - what
- id: match-w
  source: '0x9b68539cea9c680775e6c6f93841112d4c38d92a'
  file: src/FacetEthscriptionBridgeV6.sol
  line: 104
  has: require(signer == s().signerAddress, "Invalid signature");
  says: withdraw requires the recovered address to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: ecdsa-d
  source: '0x9b68539cea9c680775e6c6f93841112d4c38d92a'
  file: src/FacetEthscriptionBridgeV6.sol
  line: 160
  has: address signer = hashedMessage.recoverCalldata(deposit.signature);
  says: confirmDeposit recovers the signer of the confirmation with ECDSA
  for:
  - evidence-1
  - what
- id: match-d
  source: '0x9b68539cea9c680775e6c6f93841112d4c38d92a'
  file: src/FacetEthscriptionBridgeV6.sol
  line: 162
  has: require(signer == s().signerAddress, "Invalid signature");
  says: confirmDeposit requires the recovered address to be the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: release
  source: '0x9b68539cea9c680775e6c6f93841112d4c38d92a'
  file: src/FacetEthscriptionBridgeV6.sol
  lines:
  - 121
  - 124
  has: emit ethscriptions_protocol_TransferEthscription(
  says: withdraw emits the ethscription transfer to the request's recipient
  for:
  - what
  - whose
- id: deposit
  source: '0x9b68539cea9c680775e6c6f93841112d4c38d92a'
  file: src/FacetEthscriptionBridgeV6.sol
  line: 247
  has: s().pendingDepositHash[msg.sender] = keccak256(msg.data);
  says: users record their ethscription deposits through the fallback
  for:
  - what
  - whose
- id: solady
  source: '0x9b68539cea9c680775e6c6f93841112d4c38d92a'
  file: lib/solady/src/utils/ECDSA.sol
  lines:
  - 131
  - 134
  has: '`InvalidSignature()`'
  says: recoverCalldata reverts when the precompile returns nothing
  for:
  - what
- id: setsigner
  source: '0x9b68539cea9c680775e6c6f93841112d4c38d92a'
  file: src/FacetEthscriptionBridgeV6.sol
  lines:
  - 223
  - 225
  has: function setSigner(address signer) external onlyAdmin {
  says: the admin can replace the signer key
  for:
  - action
  - evidence-2
  - justification
  - what
- id: onlyadmin
  source: '0x9b68539cea9c680775e6c6f93841112d4c38d92a'
  file: src/FacetEthscriptionBridgeV6.sol
  line: 69
  has: require(msg.sender == s().adminAddress, "Not admin");
  says: onlyAdmin admits only the stored admin
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x2cdb0e0ce0ceee4c788f243698694d241df1655d'
  fn: getSigner()(address)
  is: '0x860a886fa0691e8f42bb17e4647403d194e022fa'
  says: the stored signer key at the block
  for:
  - what
- id: signercode
  code: '0x860a886fa0691e8f42bb17e4647403d194e022fa'
  is: empty
  says: the signer's account has no code at the block
  for:
  - notes
- id: admin
  call: '0x2cdb0e0ce0ceee4c788f243698694d241df1655d'
  fn: getAdmin()(address)
  is: '0x10d53eb2d7473860d73600e05c0e285692bcee61'
  says: the bridge's admin is this Safe
  for:
  - action
  - evidence-2
  - justification
  - what
- id: threshold
  call: '0x10d53eb2d7473860d73600e05c0e285692bcee61'
  fn: getThreshold()(uint256)
  is: '2'
  says: the admin Safe needs 2 signatures
  for:
  - evidence-2
  - what
- id: owners
  call: '0x10d53eb2d7473860d73600e05c0e285692bcee61'
  fn: getOwners()(address[])
  is:
  - '0x442be0f0d9997220bc4a8d2b4ec36fc3cac5bf28'
  - '0x6232ec92423d0bcd64ebf3996699270aa7be65da'
  - '0xb6febe927b92122be379fc062740aae14e562cd0'
  says: the admin Safe has 3 owners
  for:
  - evidence-2
  - what
- id: wenabled
  call: '0x2cdb0e0ce0ceee4c788f243698694d241df1655d'
  fn: getWithdrawalEnabled()(bool)
  is: 'true'
  says: withdrawals are enabled at the block
  for:
  - what
- id: denabled
  call: '0x2cdb0e0ce0ceee4c788f243698694d241df1655d'
  fn: getDepositEnabled()(bool)
  is: 'true'
  says: deposits are enabled at the block
  for:
  - what
- id: cancel
  source: '0x9b68539cea9c680775e6c6f93841112d4c38d92a'
  file: src/FacetEthscriptionBridgeV6.sol
  lines:
  - 215
  - 217
  has: s().cancelBlockNumber = block.number;
  says: the admin can void every signature issued before the current block
  for:
  - notes
- id: cancelblock
  call: '0x2cdb0e0ce0ceee4c788f243698694d241df1655d'
  fn: getCancelBlockNumber()(uint256)
  is: '26331137'
  says: signatures were last cancelled at block 26,331,137
  for:
  - notes
- id: nopermit
  selector: '0x9b68539cea9c680775e6c6f93841112d4c38d92a'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  absent: true
  says: the implementation has no permit function
  for:
  - notes
- id: factory
  call: '0x0000000000006396ff2a80c067f99b3d2ab4df24'
  fn: adminOf(address)(address)
  args:
  - '0x2cdb0e0ce0ceee4c788f243698694d241df1655d'
  is: '0x10d53eb2d7473860d73600e05c0e285692bcee61'
  says: the Solady ERC1967Factory names the Safe as the proxy's upgrade admin
  for:
  - admin
  - upgradeable
- id: proxycode
  bytecode: '0x2cdb0e0ce0ceee4c788f243698694d241df1655d'
  has: 6396ff2a80c067f99b3d2ab4df24
  says: the proxy's code lets the ERC1967Factory upgrade it
  for:
  - upgradeable
- id: team
  source: '0x9b68539cea9c680775e6c6f93841112d4c38d92a'
  file: src/FacetEthscriptionBridgeV6.sol
  line: 304
  has: name = "Facet Ethscription ERC20 Bridge";
  says: the contract's signing domain names Facet
  for:
  - project
- id: replay-ok
  replay: '0x607de987a77f7a5737f2b800c0dbc21d0d06313cee74d90f8104ac0d12aca5cf'
  run: eip8151
  ok: true
  says: the real deposit confirmation succeeds under EIP-8151 alone
  for:
  - evidence-3
  - justification
  - what
- id: replay-code
  replay: '0x607de987a77f7a5737f2b800c0dbc21d0d06313cee74d90f8104ac0d12aca5cf'
  run: eip8151_signer_code
  ok: false
  says: the same transaction reverts when the signer's account has real code
  for:
  - evidence-3
  - what
- id: replay-7702
  replay: '0x607de987a77f7a5737f2b800c0dbc21d0d06313cee74d90f8104ac0d12aca5cf'
  run: eip8151_signer_delegated
  ok: true
  says: it succeeds when the signer holds an EIP-7702 delegation
  for:
  - what
- id: txto
  tx: '0x607de987a77f7a5737f2b800c0dbc21d0d06313cee74d90f8104ac0d12aca5cf'
  to: '0x2cdb0e0ce0ceee4c788f243698694d241df1655d'
  ok: true
  says: the replayed transaction calls this bridge directly
  for:
  - evidence-3
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2cdb0e0c, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Facet Ethscription bridge (V6, upgradeable through its factory; admin a 2-of-3 Safe): withdraw
    and confirmDeposit accept only an ECDSA signature from one stored signer key, no ERC-1271 path; the dossier''s
    replays show a real deposit confirmation fails when the signer has code and succeeds under a 7702 delegation.
    PQ-17 migration notice, INFORMATIONAL (was LOW), not a rated PQ-15: the admin can already void every issued
    signature with cancelSignatures without the signer migrating. Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and replay re-runs as stated; one stored signer the Safe admin replaces, signatures already voidable, so a PQ-17 INFORMATIONAL notice"
  claims: "6191454c9d71e3b120720e8cdaa8c4c7517d3a28eac431c83435f100786232e9"
related: []
---

## What happens

This bridge confirms users' ethscription deposits and releases withdrawals only with an ECDSA signature from one stored signer key. If that key's account takes real code, both stop until the admin, a 2-of-3 Safe, sets a new signer; an EIP-7702 delegation keeps working.

## Evidence

- [withdraw and confirmDeposit](https://etherscan.io/address/0x9b68539cea9c680775e6c6f93841112d4c38d92a#code) recover the signature with ECDSA and require it to match the stored signer.
- [setSigner](https://etherscan.io/address/0x9b68539cea9c680775e6c6f93841112d4c38d92a#code) lets the admin, a [2-of-3 Safe](https://etherscan.io/address/0x10d53eb2d7473860d73600e05c0e285692bcee61), replace the signer key.
- A real [deposit confirmation](https://etherscan.io/tx/0x607de987a77f7a5737f2b800c0dbc21d0d06313cee74d90f8104ac0d12aca5cf) succeeds under the change but reverts when the signer's account has real code.

## Reviewer notes

### Mechanism

The address is a Solady ERC1967Factory proxy of FacetEthscriptionBridgeV6. withdraw (lines 83-140) and confirmDeposit (lines 142-191) hash an EIP-712 message, recover the signer with Solady recoverCalldata and require it to equal the stored signerAddress (lines 104, 162). withdraw then emits the ethscription transfer event to the recipient and sends a Facet transaction; confirmDeposit matches the deposit hash users recorded through the fallback (line 247) and bridges them in on Facet. recoverCalldata forwards all gas and reverts with InvalidSignature when the precompile returns nothing, so a signer with real code makes both functions revert. setSigner (lines 223-225, onlyAdmin) replaces the key; the admin is a Safe 1.5.0 with 3 owners and threshold 2, and the same Safe is the proxy's admin at the factory. At the block deposits and withdrawals are enabled, the signer is an account with no code and nonce 0, and the withdraw delay is 0.

### Checks

- Header facts: this address alone, at block 26,438,999; 3 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for a signer with code: recoverCalldata calls only the ecrecover precompile and reverts on an empty return (ECDSA.sol lines 120-134).
- Ruled out: a fixed gas amount: recoverCalldata passes gas(); the real deposit confirmation succeeds under EIP-8151 alone in the replay.
- Ruled out: a signature others already acted on (rated): users hold withdrawal signatures, but the admin can already void every issued signature with cancelSignatures (lines 215-217, last used at block 26,331,137), so the signer migrating adds nothing the operator cannot already do.
- Ruled out: an ERC-20 permit path: the implementation's code has no permit selector; the Solady ERC20 in the source tree is not compiled into this bridge.
- Ruled out: a direct path that releases ethscriptions without the signer: only withdraw emits the transfer event; the admin functions set flags, keys and hashes.
- Ruled out: the dossier's family counts 3 addresses with this code but lists no copy; this card is about this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

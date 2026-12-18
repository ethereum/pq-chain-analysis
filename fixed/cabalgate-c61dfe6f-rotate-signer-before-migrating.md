---
id: cabalgate-c61dfe6f-rotate-signer-before-migrating
format: 2
title: CabalGate refuses oracle approvals once the oracle key takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if the oracle's signing account takes real code; the owner can store a new key first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  name: CabalGate
  code: verified
  code_url: https://etherscan.io/address/0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47#code
  copies: 1
  upgradeable: 'no'
  admin: '0xfc3c962fad2c1cc77f1a0d46e7b8a2de79a21774'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Before the IdentityMD oracle moves its signing account to real code, store the oracle's new ECDSA key as
  signer with configure.
evidence_level: source
checks:
- id: ecdsa
  source: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  file: src/CabalGate.sol
  line: 327
  has: if (ECDSA.recover(OracleSignature.digest(a, 1, cfg.oracleVerifier), signature) != cfg.signer) {
  says: the attestation's signer is recovered with ECDSA and must equal the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: zero
  source: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a zero recovery is treated as an invalid signature
  for:
  - evidence-1
  - justification
  - what
- id: throw
  source: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  file: lib/openzeppelin-contracts/contracts/utils/cryptography/ECDSA.sol
  line: 173
  has: revert ECDSAInvalidSignature();
  says: an invalid signature makes recover revert
  for:
  - evidence-1
  - justification
  - what
- id: oracle
  source: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  file: src/libraries/OracleSignature.sol
  line: 6
  has: /// @notice EIP-712 digest of an IdentityMD Oracle attestation.
  says: the signed message is an IdentityMD Oracle attestation
  for:
  - action
  - what
- id: approve
  source: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  file: src/CabalGate.sol
  lines:
  - 332
  - 336
  has: r.status = Status.Approved;
  says: a valid approving attestation marks the request approved for up to five minutes
  for:
  - what
- id: execgate
  source: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  file: src/CabalGate.sol
  line: 391
  has: if (r.status != Status.Approved || r.buy != buy || r.version != configVersion) revert InvalidRequest();
  says: a trade executes only for an approved request
  for:
  - what
- id: signerslot
  storage: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  slot: '0xbbc70db1b6c7afd11e79c0fb0051300458f1a3acb8ee9789d9b6b26c61ad9bc9'
  is: '0x0000000000000000000000005598aa9146215bc13eb26f2c692ad1461fd32982'
  says: the signer of configuration 1 is 0x5598aa91
  for:
  - action
  - what
- id: version
  call: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  fn: configVersion()(uint64)
  is: '1'
  says: configuration 1 is the current one
  for:
  - what
- id: signercode
  code: '0x5598aa9146215bc13eb26f2c692ad1461fd32982'
  is: empty
  says: the stored signer has no code at the block
  for:
  - notes
- id: configure
  source: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  file: src/CabalGate.sol
  line: 209
  has: function configure(Config calldata cfg) external onlyOwner nonReentrant {
  says: the owner can store a new configuration
  for:
  - action
  - evidence-2
  - justification
- id: store
  source: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  file: src/CabalGate.sol
  line: 226
  has: _configs[++configVersion] = cfg;
  says: a new configuration, with its signer, becomes the current one
  for:
  - action
  - evidence-2
  - justification
- id: owner
  call: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  fn: owner()(address)
  is: '0xfc3c962fad2c1cc77f1a0d46e7b8a2de79a21774'
  says: the owner of the gate
  for:
  - action
  - evidence-2
  - justification
- id: ownercode
  code: '0xfc3c962fad2c1cc77f1a0d46e7b8a2de79a21774'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: cfgsim
  call: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  data: '0x5903cf060000000000000000000000001397434cd35e8a9c8ac312a61d3a285eb31dea56000000000000000000000000d34a99bc0f67ae1bbd63c660e6d0b0dd03e263b70000000000000000000000000000000000000000000000000000000000000002000000000000000000000000c61dfe6f2aca035ee09eb2ce7a603ee6d744dd476f7261636c652e72657175657374406f7261636c652d3100000000000000000000000000000000000000000000000000000000000000d3c21bcecceda1000000000000000000000000000000000000000000000000084595161401484a000000000000000000000000000000000000000000000000000000000000000000012c00000000000000000000000000000000000000000000000000000000000001f4000000000000000000000000000000000000000000000000000000000000001e000000000000000000000000000000000000000000000000000000000000001400000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000000'
  from: '0xfc3c962fad2c1cc77f1a0d46e7b8a2de79a21774'
  is: 0x
  says: the owner's configure call with a new signer succeeds at the block
  for:
  - action
  - evidence-2
  - justification
- id: hookgate
  call: '0xf41b6ff942a082c0d320a0c151310ac2a922a0c0'
  fn: gate()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: the hook has no gate bound
  for:
  - justification
  - what
- id: gatecheck
  source: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  file: src/CabalGate.sol
  line: 245
  has: hook.gate() != address(this)
  says: a submission reverts unless the hook names this gate
  for:
  - what
- id: submitnow
  call: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  fn: submitBuyRequest(uint256,string)(bytes32)
  args:
  - '1'
  - x
  from: '0x0000000000000000000000000000000000000001'
  reverts_with: '0x35be3ac8'
  says: a buy request reverts with InvalidConfig at the block
  for:
  - justification
  - what
- id: submitbound
  call: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  fn: submitBuyRequest(uint256,string)(bytes32)
  args:
  - '1'
  - x
  from: '0x0000000000000000000000000000000000000001'
  override:
    '0xf41b6ff942a082c0d320a0c151310ac2a922a0c0':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000006': '0x000000000000000000000001c61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  reverts_with: '0xfb8f41b2'
  says: with this gate bound in the hook, the same request passes the configuration checks and stops only at the
    IMD payment allowance
  for:
  - what
- id: hookowner
  call: '0xf41b6ff942a082c0d320a0c151310ac2a922a0c0'
  fn: owner()(address)
  is: '0xfc3c962fad2c1cc77f1a0d46e7b8a2de79a21774'
  says: the hook's owner is the gate's owner
  for:
  - what
- id: bindsim
  call: '0xf41b6ff942a082c0d320a0c151310ac2a922a0c0'
  data: '0x88315a40000000000000000000000000c61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  from: '0xfc3c962fad2c1cc77f1a0d46e7b8a2de79a21774'
  is: 0x
  says: the hook owner's setGate call binding this gate succeeds at the block
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  is: '0'
  says: the gate holds no ETH
  for:
  - notes
- id: imdbal
  call: '0xd34a99bc0f67ae1bbd63c660e6d0b0dd03e263b7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  is: '0'
  says: the gate holds no IMD
  for:
  - notes
- id: cabalbal
  call: '0x450e5910decee15c3ac056e3ed66cb5ea3dd33be'
  fn: balanceOf(address)(uint256)
  args:
  - '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  is: '0'
  says: the gate holds no CABAL
  for:
  - notes
- id: nftgas
  source: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  file: src/CabalGate.sol
  line: 506
  has: 'IDENTITY_NFT.staticcall{gas: 30000}'
  says: the only fixed gas amount goes to the identity NFT's balanceOf, not to the precompile
  for:
  - notes
- id: clear
  source: '0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47'
  file: src/CabalGate.sol
  lines:
  - 357
  - 358
  has: if (!staleConfig && block.timestamp < r.deadline) revert InvalidRequest();
  says: a pending request can be cleared by its requester after its one-hour deadline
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
- who: r-c61dfe6f, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: CabalGate 0xc61dfe6f. onOracleResult rebuilds the EIP-712 digest of an IdentityMD Oracle attestation
    and requires ECDSA.recover to equal cfg.signer (line 327). OZ recover reverts on a zero recovery, so a signer
    whose account has real code is refused, and an EIP-7702 delegation still works. Only approved requests trade
    CABAL/IMD. At block 26438999 the signer is 0x5598aa91 (no code), configVersion is 1, and owner 0xfc3c962f (no
    code) can replace the signer through configure (simulated OK). Dormant: hook 0xf41b6ff9 has gate()=0, so submissions
    revert InvalidConfig. Its owner, the same 0xfc3c962f, can bind this gate with setGate (simulated OK), and once
    the gate is bound a request passes the config checks. The gate holds no ETH, no IMD and no CABAL. No ERC-1271
    path. The only fixed gas amount (30,000) goes to the NFT balanceOf. INFORMATIONAL PQ-17 notice, liveness, whose
    null. The refuter agreed.'
- who: "reader-60"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: CabalGate.sol:327 requires the stored ECDSA signer; pinned checks confirm owner rotation and a dormant hook the owner can bind, with no duplicate or alternate approval path."
  claims: "4b3a4d20e2b3273a61280ded1f8816e004b70570cdb6d5b6b466fbb836773fe7"
related: []
---

## What happens

CabalGate trades CABAL against IMD only after an IdentityMD oracle approval signed with ECDSA by one stored key. It is dormant: its hook has no gate bound, so requests revert; the owner can bind this gate. An oracle key whose account takes real code is refused; an EIP-7702 delegation keeps working.

## Evidence

- [onOracleResult](https://etherscan.io/address/0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47#code) recovers the attestation's signer with ECDSA and rejects it unless it equals the stored signer; a zero recovery reverts.
- [configure](https://etherscan.io/address/0xc61dfe6f2aca035ee09eb2ce7a603ee6d744dd47#code) lets the owner, an account without code, store a new signer.

## Reviewer notes

### Mechanism

submitBuyRequest and submitSellRequest (CabalGate.sol 230-304) check the hook, take the Intake's price in IMD and file an oracle request. The Intake calls onOracleResult (310-342), which checks the attestation fields, rebuilds the EIP-712 digest (OracleSignature.sol) and requires ECDSA.recover of it to equal cfg.signer (line 327). OpenZeppelin's recover reverts on a zero recovery (ECDSA.sol 148-150, 173), so under EIP-8151 a signer with real code makes the callback revert; the request stays pending until its one-hour deadline, when its requester can clear it (357-358). An approving attestation marks the request approved (332-336), and only approved requests execute a swap (391). configure (209-214) lets the owner store a new configuration with a new signer (226). At block 26,438,999 the signer is 0x5598aa91, an account with no code, under configuration 1; the hook 0xf41b6ff9 reports gate zero, so every submission reverts at line 245; its owner, the gate's owner 0xfc3c962f, can bind this gate with setGate.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a signer with code: onOracleResult calls only ECDSA.recover (line 327).
- Ruled out: a fixed gas budget for the recovery: the only fixed amount, 30,000, goes to the identity NFT's balanceOf (line 506).
- Ruled out: a closed path: the hook owner's setGate call binding this gate succeeds at the block, and with the gate bound a buy request passes the configuration checks.
- Ruled out: funds at stake today: the gate holds no ETH, no IMD and no CABAL at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

---
id: tokenizationspokeinstance-6493a238-signed-shortcut-lost
format: 2
title: Aave vault share holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost, for holders whose accounts take real code; approve still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6493a23874b506d5bb6038ea44ae9cc74cd00849'
  name: TokenizationSpokeInstance
  project: aave
  code: verified
  code_url: https://etherscan.io/address/0xb6612f3f1576a1df57309c55201dc5f03ac57639#code
  proxy_of: '0xb6612f3f1576a1df57309c55201dc5f03ac57639'
  copies: 1
  upgradeable: 'yes'
  admin: '0xa3d0e1aca01a6f39237ea1e6e7a083aafbcb623a'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell share holders to use approve, not permit, once their accounts take real code, or upgrade permit to
  ask ERC-1271.
evidence_level: source
checks:
- id: permit-ecdsa
  source: '0xb6612f3f1576a1df57309c55201dc5f03ac57639'
  file: src/spoke/TokenizationSpoke.sol
  line: 219
  has: 'require(owner == ECDSA.recover({hash: digest, v: v, r: r, s: s}), InvalidSignature());'
  says: permit accepts only an ECDSA signature whose recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-guards
  source: '0xb6612f3f1576a1df57309c55201dc5f03ac57639'
  file: src/spoke/TokenizationSpoke.sol
  lines:
  - 206
  - 214
  has: require(block.timestamp <= deadline, InvalidSignature());
  says: before the recovery permit checks only the deadline and consumes the owner's permit nonce
  for:
  - evidence-1
- id: approve
  source: '0xb6612f3f1576a1df57309c55201dc5f03ac57639'
  file: src/dependencies/openzeppelin-upgradeable/ERC20Upgradeable.sol
  lines:
  - 150
  - 152
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance by a direct call, without a signature
  for:
  - action
  - justification
  - what
- id: sel-permit
  selector: '0xb6612f3f1576a1df57309c55201dc5f03ac57639'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the running code has permit
  for:
  - what
- id: sel-approve
  selector: '0xb6612f3f1576a1df57309c55201dc5f03ac57639'
  fn: approve(address,uint256)
  says: the running code has approve
  for:
  - what
- id: intent
  source: '0xb6612f3f1576a1df57309c55201dc5f03ac57639'
  file: src/utils/IntentConsumer.sol
  line: 36
  has: SignatureChecker.isValidSignatureNowCalldata(signer, digest, signature),
  says: the signed deposit, mint, withdraw and redeem functions verify through SignatureChecker
  for:
  - evidence-2
  - what
- id: sig-1271
  source: '0xb6612f3f1576a1df57309c55201dc5f03ac57639'
  file: src/dependencies/openzeppelin/SignatureChecker.sol
  lines:
  - 53
  - 58
  has: return isValidERC1271SignatureNow(signer, hash, signature);
  says: a signer with code is checked through ERC-1271, not ECDSA
  for:
  - action
  - evidence-2
  - what
- id: maxdeposit
  call: '0x6493a23874b506d5bb6038ea44ae9cc74cd00849'
  fn: maxDeposit(address)(uint256)
  args:
  - '0x0000000000000000000000000000000000000001'
  is: '400000000000000000000'
  says: the vault accepts deposits of up to 400 units of an 18-decimal asset at the block
  for:
  - evidence-3
  - what
- id: maxdeposit-src
  source: '0xb6612f3f1576a1df57309c55201dc5f03ac57639'
  file: src/spoke/TokenizationSpoke.sol
  lines:
  - 268
  - 271
  has: if (!config.active || config.halted) {
  says: maxDeposit is zero unless the hub lists the spoke as active and not halted
  for:
  - evidence-3
  - what
- id: supply
  call: '0x6493a23874b506d5bb6038ea44ae9cc74cd00849'
  fn: totalSupply()(uint256)
  is: '0'
  says: no shares exist at the block
  for:
  - evidence-3
  - what
- id: asset
  call: '0x6493a23874b506d5bb6038ea44ae9cc74cd00849'
  fn: asset()(address)
  is: '0x45804880De22913dAFE09f4980848ECE6EcbAf78'
  says: the vault's asset is PAXG
  for:
  - evidence-3
- id: initialized
  storage: '0x6493a23874b506d5bb6038ea44ae9cc74cd00849'
  slot: '0xf0c57e16840df040f15088dc2f81fe391c3923bec73e23a9662efc9c229c6a00'
  is: 1
  says: the proxy is initialized
  for:
  - notes
- id: mint
  source: '0xb6612f3f1576a1df57309c55201dc5f03ac57639'
  file: src/spoke/TokenizationSpoke.sol
  line: 393
  has: _mint(receiver, shares);
  says: shares are minted to the depositor's receiver
  for:
  - whose
- id: burn
  source: '0xb6612f3f1576a1df57309c55201dc5f03ac57639'
  file: src/spoke/TokenizationSpoke.sol
  lines:
  - 411
  - 412
  has: _burn(owner, shares);
  says: withdrawals burn the holder's shares and pay out the asset
  for:
  - whose
- id: team
  source: '0xb6612f3f1576a1df57309c55201dc5f03ac57639'
  file: src/spoke/TokenizationSpoke.sol
  line: 16
  has: /// @author Aave Labs
  says: the source names Aave Labs as its author
  for:
  - project
  - what
- id: admin-owner
  call: '0xa3d0e1aca01a6f39237ea1e6e7a083aafbcb623a'
  fn: owner()(address)
  is: '0x187AAE17d4931310B3fc75743e7F16Bdc9eD77e9'
  says: the ProxyAdmin, which can upgrade the vault, is owned by this Safe
  for:
  - action
- id: safe-threshold
  call: '0x187aae17d4931310b3fc75743e7f16bdc9ed77e9'
  fn: getThreshold()(uint256)
  is: '5'
  says: the ProxyAdmin's owner is a Safe that needs 5 signatures
  for:
  - action
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-6493a238, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-59, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Migration notice: the Aave PAXG vault''s share permit is ECDSA only; approve stays open and the
    *WithSig deposit and withdraw ask signers with code through ERC-1271. Live at the block: permit is guarded only
    by deadline and nonce; the spoke is active with its 400 PAXG cap unused, no shares yet. LOW to INFORMATIONAL;
    refuter agrees.'
- who: "reader-59"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit-ecdsa and approve: share permit is ECDSA only, approve direct; step 6: live, permit has only deadline and nonce, deposits open, no shares yet"
  claims: "4d996ea723505830ac2cf32d559122e3d691b8c84575eedb03abff3cfc0717a4"
related: []
---

## What happens

This Aave vault share token lets a holder approve a spender by an ECDSA-signed permit, or directly with approve. A holder whose account takes real code loses permit; approve, and the signed deposit and withdraw calls that ask ERC-1271, keep working. Deposits are open and no shares exist yet.

## Evidence

- [permit](https://etherscan.io/address/0xb6612f3f1576a1df57309c55201dc5f03ac57639#code) requires the owner to equal the address ECDSA recovers; the only other checks are the deadline and the owner's nonce.
- [The signed deposit and withdraw functions](https://etherscan.io/address/0xb6612f3f1576a1df57309c55201dc5f03ac57639#code) check signers that have code through ERC-1271.
- [The vault](https://etherscan.io/address/0x6493a23874b506d5bb6038ea44ae9cc74cd00849#readProxyContract) accepts deposits of up to 400 PAXG and has issued no shares.

## Reviewer notes

### Mechanism

The address is a transparent proxy for TokenizationSpokeInstance, an ERC-4626 wrapper of PAXG (asset id 5) on an Aave hub; it is initialized as Wrapped Aave Global Dollar PAXG. permit (TokenizationSpoke.sol lines 197-221) checks the deadline (an argument), consumes the owner's permit nonce (a per-owner counter a fresh signature meets), and requires owner == ECDSA.recover(digest, v, r, s), with no ERC-1271 branch; it then sets the allowance. It reads no pause flag, no hub state and no cap, so the path is open at the block for any holder, with no setter that closes or reopens it; only an upgrade by the ProxyAdmin, owned by a 5-of-8 Safe, can change it. Under EIP-8151 recover returns nothing for an owner with real code, so permit reverts for that owner. approve (ERC20Upgradeable line 150) is not overridden and sets the same allowance by a direct call. depositWithSig, mintWithSig, withdrawWithSig and redeemWithSig go through IntentConsumer, which uses OpenZeppelin's SignatureChecker: a signer with code is asked through ERC-1271, so those paths are not lost. depositWithPermit calls the underlying asset's permit inside try/catch, which is the asset's own check, not this contract's. At the block maxDeposit returns 400e18, which by lines 268-271 means the hub lists this spoke as active and not halted, and totalSupply is 0.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for permit: lines 197-221 call ECDSA.recover only.
- Ruled out: a closed path: permit reads no pause, phase or cap, and the proxy is initialized (Initializable slot is 1).
- Ruled out: a rated issue: nothing here fails under EIP-8151 with nobody migrating; ECDSA.recover forwards all gas, and no signature is checked later on chain.
- Ruled out: unused implementation: this address is the initialized proxy itself, and the dossier lists no other copies.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

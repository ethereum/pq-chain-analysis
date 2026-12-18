---
id: wtao-65ec9a51-signed-shortcut-lost
format: 2
title: WTAO permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: A way of signing is lost for holders whose accounts take real code; approve by direct call remains,
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  name: WTAO
  code: verified
  code_url: https://etherscan.io/address/0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit fails once their account takes real code; approve by direct call still works.
evidence_level: source
checks:
- id: permit
  source: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  file: ERC20Permit.sol
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: signercheck
  source: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  file: ERC20Permit.sol
  lines:
  - 62
  - 64
  has: if (signer != owner) {
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  file: ECDSA.sol
  line: 142
  has: address signer = ecrecover(hash, v, r, s);
  says: the recover helper calls the ecrecover precompile
  for:
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  file: ERC20.sol
  lines:
  - 132
  - 136
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  fn: totalSupply()(uint256)
  is: 0
  says: the token's supply is 0 at the block
  for:
  - evidence-3
  - what
- id: paused
  call: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - evidence-3
  - what
- id: no-1271
  selector: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 single-hash signature check
  for:
  - what
- id: no-1271-legacy
  selector: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 signature check
  for:
  - what
- id: permit-code
  selector: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code dispatches permit
  for:
  - what
- id: approve-code
  selector: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  fn: approve(address,uint256)
  says: the deployed code dispatches approve
  for:
  - what
- id: gas
  bytecode: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  has: 6020604051602081039080840390855afa
  says: the ecrecover call is made with GAS, forwarding all remaining gas
  for:
  - notes
- id: no-proxy
  storage: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: no-upgrade
  selector: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: roles
  logs: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  topic: '0x2f8788117e7eff1d82e926ec794901d17c78024a50270940304540a733656f0d'
  from: 23234815
  to: 23234815
  count: 3
  has: e97a3d193eaef7cc95756515950f4f7dd4115bb9
  says: the deployment emitted three role grants, all naming the deployer account
  for:
  - notes
- id: minter
  call: '0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8'
  fn: hasRole(bytes32,address)(bool)
  args:
  - '0x9f2df0fed2c77648de5860a4cc508cd0818c85b8b8a1ab4ceeef8d981c8956a6'
  - '0xe97a3d193eaef7cc95756515950f4f7dd4115bb9'
  is: true
  says: the account named in the deployment's grants holds the minter role at the block
  for:
  - notes
- id: minter-code
  code: '0xe97a3d193eaef7cc95756515950f4f7dd4115bb9'
  is: empty
  says: the minter account holds no code at the block
  for:
  - notes
- id: minter-nonce
  nonce: '0xe97a3d193eaef7cc95756515950f4f7dd4115bb9'
  is: 3
  says: the minter account has sent three transactions by the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-65ec9a51, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: WTAO at 0x65ec9a51 is a directly deployed OpenZeppelin ERC20Permit token (not a proxy, no upgrade
    function): permit recovers the holder with ECDSA/ecrecover and reverts unless the signer equals the owner argument,
    with no ERC-1271 path, beside direct approve that needs no signature. A holder whose account takes real code
    loses permit only; approve stays and an EIP-7702 delegation keeps permit. At the block totalSupply is 0, paused()
    is false and the minter role sits with a codeless account of nonce 3, so the token can still be minted. Migration
    notice PQ-19 INFORMATIONAL, liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers via ECDSA/ecrecover and reverts unless it equals owner, with no ERC-1271, beside direct approve; the card states supply 0 and not paused at the block."
  claims: "c79337bdc94aaa9026788df9907a7fc07e8ae907e6bcf27db4009ed2808f14ef"
related: []
---

## What happens

A holder sets an allowance by signed permit or by calling approve. Permit recovers the holder with ecrecover and requires it to equal the owner; an account with real code loses permit while approve still works; an EIP-7702 delegation keeps it. At the block supply is 0 and the token is not paused.

## Evidence

- [permit](https://etherscan.io/address/0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8#code) recovers the holder with ECDSA and requires the result to equal the owner argument.
- [approve](https://etherscan.io/address/0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8#code) sets the caller's allowance with no signature.
- At the block [totalSupply](https://etherscan.io/address/0x65ec9a51d48b7f211eb803c3cce33ebd9706f4b8#readContract) reads 0 and the token is not paused.

## Reviewer notes

### Mechanism

WTAO is a directly deployed ERC20 token with OpenZeppelin v5.0.2 ERC20Permit (WTAO.sol line 10); it is not a proxy and has no upgrade function. permit(owner, spender, value, deadline, v, r, s) (ERC20Permit.sol lines 44-67) checks the deadline, builds the EIP-712 digest from the stored domain and the owner's next nonce, recovers the signer with ECDSA.recover (line 61; ECDSA.sol line 142 calls the ecrecover precompile with all remaining gas), reverts unless the signer equals the owner argument (lines 62-64), and calls _approve(owner, spender, value) (line 66). There is no ERC-1271 branch. Under EIP-8151 ecrecover returns empty output when the recovered account has real code, the recovered address is zero, ECDSA.recover reverts with ECDSAInvalidSignature, and permit fails; an EIP-7702 delegation still recovers. approve(spender, value) (ERC20.sol lines 132-136) takes the allowance owner from _msgSender() and needs no signature. Neither path has a pause modifier; _update (WTAO.sol lines 39-41) applies whenNotPaused only to transfers, mints and burns. The constructor (WTAO.sol lines 15-22) granted DEFAULT_ADMIN_ROLE and PAUSER_ROLE to its admin argument and MINTER_ROLE to its bridgeMinter argument; the deployment's role events name 0xe97a3d193eaef7cc95756515950f4f7dd4115bb9 for all three, and at the block that account holds the minter role, has no code and nonce 3. At block 26,438,999 totalSupply is 0, so no holder exists yet, and paused() is false.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders whose accounts hold code: permit compares the recovered address with the owner argument and reverts otherwise; neither isValidSignature selector is in the runtime code.
- Ruled out: A second signed path: permit is the only signature check in the verified source; no other function takes a signature.
- Ruled out: The path is not closed: the token is not paused and the minter role is held by an account with no code and nonce 3, so the token can still be minted and holders can exist.
- Ruled out: A failure with nobody migrating: Solidity's ecrecover call forwards all remaining gas (no fixed amount), and the dossier lists no replay of a real transaction against this code.
- Ruled out: This address alone: not a proxy and no upgrade function; the dossier lists no copies. The state reads here are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

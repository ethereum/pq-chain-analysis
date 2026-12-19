---
id: ukraine-662989a9-signed-shortcut-lost
format: 2
title: UKRAINE permit and signed delegation stop for accounts with real code
status: confirmed
severity: INFORMATIONAL
justification: Holders with real code lose the signed permit and delegation; direct approve and delegate remain,
  nothing is locked.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  name: Ukraine
  code: verified
  code_url: https://etherscan.io/address/0x662989a9b0b5e0d794bbe2a2c090af999b7dad64#code
  copies: 1
  upgradeable: 'no'
  admin: '0x8f54c98362a5e3ba5e969278f8d69fbfcd2e5da7'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit and delegateBySig fail once their account takes real code; approve and delegate
  by direct call still work.
evidence_level: source
checks:
- id: permit-recover
  source: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  file: draft-ERC20Permit.sol
  line: 56
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-check
  source: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  file: draft-ERC20Permit.sol
  line: 57
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  file: draft-ERC20Permit.sol
  line: 59
  has: _approve(owner, spender, value);
  says: permit sets the owner's allowance after the check
  for:
  - what
- id: permit-code
  selector: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code dispatches permit
  for:
  - evidence-1
  - what
- id: delegate-recover
  source: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  file: ERC20Votes.sol
  lines:
  - 142
  - 147
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers the signer of the EIP-712 delegation with ECDSA
  for:
  - action
  - evidence-2
  - justification
  - what
- id: delegate-call
  source: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  file: ERC20Votes.sol
  line: 149
  has: _delegate(signer, delegatee);
  says: delegateBySig delegates the recovered signer's votes
  for:
  - evidence-2
  - what
- id: delegate-code
  selector: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  fn: delegateBySig(address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code dispatches delegateBySig
  for:
  - evidence-2
  - what
- id: delegate
  source: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  file: ERC20Votes.sol
  lines:
  - 126
  - 128
  has: _delegate(_msgSender(), delegatee);
  says: delegate sets the caller's own delegation with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: approve
  source: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  file: ERC20.sol
  lines:
  - 136
  - 139
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ecrecover
  source: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  file: ECDSA.sol
  line: 169
  has: address signer = ecrecover(hash, v, r, s);
  says: the recover helper calls the ecrecover precompile
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 single-hash signature check
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  selector: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy ERC-1271 signature check
  for:
  - evidence-2
  - what
- id: supply
  call: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  fn: totalSupply()(uint256)
  is: '44000000000000000000000000'
  says: the token's total supply at the block is 44,000,000 UKRAINE
  for:
  - evidence-3
- id: no-proxy
  storage: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
- id: gas
  bytecode: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  has: 6020604051602081039080840390855afa
  says: the ecrecover call forwards all remaining gas, not a fixed amount
  for:
  - notes
- id: held
  call: '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  fn: balanceOf(address)(uint256)
  args:
  - '0x662989a9b0b5e0d794bbe2a2c090af999b7dad64'
  is: '21996545000000000000000000'
  says: the contract holds 21,996,545 UKRAINE for airdrop claims at the block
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
- who: r-662989a9, the row's refuter
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-153, the reader who settled the row
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Ukraine (UKRAINE) at 0x662989a9 is a directly deployed OpenZeppelin ERC20Votes/ERC20Permit token
    (no proxy, no DELEGATECALL, no upgrade selector): permit and delegateBySig recover the signer with ECDSA/ecrecover
    and revert unless it matches, with no ERC-1271 path, beside direct approve and delegate that act on the caller
    with no signature. A holder whose account takes real code loses both signed paths only; direct approve and delegate
    stay and an EIP-7702 delegation keeps them. At the block totalSupply is 44,000,000 UKRAINE and the contract
    holds 21,996,545 UKRAINE (unpriced). Migration notice PQ-19 INFORMATIONAL, liveness; refuter agreed.'
- who: "reader-153"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and delegateBySig recover with ECDSA/ecrecover and revert unless the signer matches, with no ERC-1271, beside direct approve and delegate; supply is 44,000,000 at the block."
  claims: "47dc0f28c0906a9092b3a6c23916ca36abe3481f9fa391e5b782f2fbd54bec07"
related: []
---

## What happens

A UKRAINE holder sets an allowance by signed permit or approve, and delegates votes by signed delegateBySig or delegate. Permit and delegateBySig recover the signer with ecrecover; an account with real code loses both, approve and delegate still work, and an EIP-7702 delegation keeps them.

## Evidence

- [permit](https://etherscan.io/address/0x662989a9b0b5e0d794bbe2a2c090af999b7dad64#code) recovers the holder with ECDSA and requires the result to equal the owner argument.
- The [verified source](https://etherscan.io/address/0x662989a9b0b5e0d794bbe2a2c090af999b7dad64#code) shows delegateBySig recovering the signer with ECDSA; approve and delegate need no signature.
- At the block [totalSupply](https://etherscan.io/address/0x662989a9b0b5e0d794bbe2a2c090af999b7dad64#readContract) reads 44,000,000 UKRAINE and the contract is not a proxy and has no upgrade function.

## Reviewer notes

### Mechanism

Ukraine (contracts/Ukraine.sol line 19) is an ERC-20 token inheriting OpenZeppelin v4.4.1 ERC20Permit and ERC20Votes (v4.5.0). permit(owner, spender, value, deadline, v, r, s) (draft-ERC20Permit.sol lines 41-60) checks the deadline, builds the EIP-712 digest from the stored domain and the owner's next nonce, recovers the signer with ECDSA.recover (line 56; ECDSA.sol line 169 calls the ecrecover precompile), requires signer == owner (line 57) and calls _approve(owner, spender, value) (line 59). delegateBySig(delegatee, nonce, expiry, v, r, s) (ERC20Votes.sol lines 133-150) checks expiry, recovers the signer with ECDSA.recover (lines 142-147), requires nonce == _useNonce(signer) (line 148) and calls _delegate(signer, delegatee) (line 149). Neither function has an ERC-1271 branch. Under EIP-8151 ecrecover returns empty output when the recovered account has real code; ECDSA.recover then reverts with 'ECDSA: invalid signature' (ECDSA.sol lines 26-27 and 169-172), so both signed paths fail for that account, while an EIP-7702 delegation still recovers. approve (ERC20.sol lines 136-140) and delegate (ERC20Votes.sol lines 126-128) act on _msgSender() with no signature. The contract is not a proxy and has no upgrade function; totalSupply at the block is 44,000,000 UKRAINE.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: An ERC-1271 path for holders with code: neither isValidSignature selector is in the runtime code, and permit and delegateBySig compare the recovered address directly.
- Ruled out: A second signed path: permit and delegateBySig are the only functions of this contract that recover a signature; claim uses a Merkle proof over msg.sender and takes no signature.
- Ruled out: A failure with nobody migrating: the ecrecover call forwards all remaining gas (no fixed amount in the bytecode), and the dossier lists no replay of a real transaction against this code.
- Ruled out: This address alone: the EIP-1967 implementation slot is empty and the code has no upgrade function; the dossier lists no copies.
- Ruled out: The token is live at the block: totalSupply is 44,000,000 UKRAINE and the contract holds 21,996,545 UKRAINE for airdrop claims, so holders exist and the signed paths are reachable.
- Ruled out: A sender-gas-limits card: the dossier has no replay for this row and no transaction of this token is known to fail on its sender's gas limit.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-17: reviewed again and rewritten from checks that were re-run.

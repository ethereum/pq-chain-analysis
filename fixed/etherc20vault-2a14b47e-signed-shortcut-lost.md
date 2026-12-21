---
id: etherc20vault-2a14b47e-signed-shortcut-lost
format: 2
title: StakeWise vault shares lose permit for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Permit needs an ECDSA signature from the holder, but a direct approve does the same act without one.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x2a14b47e551288f3f5e35842970cc2bc78ceb47d'
  name: EthErc20Vault
  project: stakewise
  code: verified
  code_url: https://etherscan.io/address/0x36f3584391023a566fc1394a6aa5ff2975a8abf7#code
  proxy_of: '0x36f3584391023a566fc1394a6aa5ff2975a8abf7'
  copies: 18
  family: b3deddbcb1376909936e3b88b9353e3e
  upgradeable: 'yes'
value:
  usd: 3337
  whose: mixed
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders whose accounts take real code to call approve directly; an EIP-7702 delegation keeps
  permit working.
evidence_level: source
checks:
- id: permit-recover
  source: '0x36f3584391023a566fc1394a6aa5ff2975a8abf7'
  file: contracts/base/ERC20Upgradeable.sol
  line: 91
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0x36f3584391023a566fc1394a6aa5ff2975a8abf7'
  file: contracts/base/ERC20Upgradeable.sol
  line: 104
  has: if (recoveredAddress == address(0) || recoveredAddress != owner) {
  says: permit reverts unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0x36f3584391023a566fc1394a6aa5ff2975a8abf7'
  file: contracts/base/ERC20Upgradeable.sol
  lines:
  - 54
  - 56
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's allowance directly, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: team
  source: '0x36f3584391023a566fc1394a6aa5ff2975a8abf7'
  file: contracts/vaults/ethereum/EthErc20Vault.sol
  line: 26
  has: '@author StakeWise'
  says: the verified source names StakeWise as its author
  for:
  - project
  - what
- id: deposit-mint
  source: '0x36f3584391023a566fc1394a6aa5ff2975a8abf7'
  file: contracts/vaults/modules/VaultEnterExit.sol
  line: 140
  has: _mintShares(to, shares);
  says: depositors receive shares for the ETH they deposit
  for:
  - whose
- id: fee-mint
  source: '0x36f3584391023a566fc1394a6aa5ff2975a8abf7'
  file: contracts/vaults/modules/VaultState.sol
  line: 198
  has: _mintShares(_feeRecipient, feeRecipientShares);
  says: the operator's fee recipient also receives shares
  for:
  - whose
- id: supply
  call: '0x2a14b47e551288f3f5e35842970cc2bc78ceb47d'
  fn: totalSupply()(uint256)
  args: []
  is: '1711430791286324039'
  says: the vault has shares outstanding at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-2a14b47e-s, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). The StakeWise EthErc20Vault proxy (ckETH; implementation
    0x36f3...abf7) accepts permit only when ecrecover equals the owner named in the call, with no ERC-1271 branch,
    while approve sets the same allowance directly. It holds 1.849 ETH; whose is mixed because the operator''s fee
    recipient holds some of the shares. The validators-manager path asks ERC-1271 for a signer with code (its own
    row is removed). The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (ERC20Upgradeable.sol:91,104) requires ecrecover to equal owner; approve (54-56) sets the caller's allowance directly; node shows ckETH, version 5, shares outstanding"
  claims: "3ba4d112b9c81d6d13aba6f06bbd390935071644d9f7e652a5be25f2867a782c"
related: []
---

## What happens

This StakeWise vault's share token lets a holder approve a spender with a signed permit, checked with ECDSA against the holder. A holder whose account takes real code loses permit; a direct approve still works, and nothing is locked.

## Evidence

- [permit](https://etherscan.io/address/0x36f3584391023a566fc1394a6aa5ff2975a8abf7#code) recovers the signer with ecrecover and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x36f3584391023a566fc1394a6aa5ff2975a8abf7#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy to the EthErc20Vault implementation (vault version 5, shares named Cryptoknight Staked ETH, ckETH, with supply above zero at the block). ERC20Upgradeable.permit (lines 81-112) builds the EIP-712 Permit hash, calls ecrecover and reverts unless the recovered address is non-zero and equals owner; it then sets allowance[owner][spender]. Under EIP-8151 ecrecover returns nothing for an owner whose account has real code, so permit reverts for that holder. approve (lines 54-61) sets allowance[msg.sender][spender] with no signature, so the same act stays open by a direct call. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: the validators manager path: _isValidatorsManager accepts a direct call from the manager, and its signature check uses SignatureChecker.isValidSignatureNow, which asks a manager with code through ERC-1271 (SignatureChecker lines 22-28), so it does not depend on ecrecover for a manager with code.
- Ruled out: an unused implementation: this address is the proxy users call, with shares outstanding at the block (totalSupply above zero).
- Ruled out: a rated issue: nothing breaks with nobody migrating; no fixed gas amount is given to the precompile (permit uses the Solidity ecrecover builtin, which forwards all gas).
- Ruled out: other copies of this code (17 more addresses) are not covered by this card.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

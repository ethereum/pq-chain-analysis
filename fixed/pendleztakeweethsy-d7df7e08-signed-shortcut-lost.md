---
id: pendleztakeweethsy-d7df7e08-signed-shortcut-lost
format: 2
title: SY-zs-weETH holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed permit, and only by moving its account to real code; a direct approve
  call stays open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xd7df7e085214743530aff339afc420c7c720bfa7'
  name: PendleZtakeWeETHSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70#code
  proxy_of: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  copies: 2
  family: e7a1f6500286a288aa8ddb782d52cb9d
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 376
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-body
  source: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 44
  - 55
  has: ') public virtual override { require(block.timestamp <= deadline, "ERC20Permit: expired deadline"); bytes32
    structHash = keccak256(abi.encode(_PERMIT_TYPEHASH, owner, spender, value, _useNonce(owner), deadline)); bytes32
    hash = _hashTypedDataV4(structHash); address signer = ECDSA.recover(hash, v, r, s); require(signer == owner,
    "ERC20Permit: invalid signature"); _approve(owner, spender, value); }'
  says: 'the whole permit body: it recovers with ECDSA and calls no account of the holder'
  for:
  - evidence-1
  - what
- id: recover
  source: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 52
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must be the holder named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  file: contracts/pendle/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 54
  has: _approve(owner, spender, value);
  says: a valid permit sets the allowance of the holder named in it
  for:
  - evidence-1
- id: ecrecover
  source: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 139
  - 141
  has: address signer = ecrecover(hash, v, r, s); if (signer == address(0)) { return (address(0), RecoverError.InvalidSignature);
  says: the recovery is the ecrecover precompile; an empty answer is an error
  for:
  - what
- id: throw
  source: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 153
  has: _throwError(error);
  says: recover reverts on that error
  for:
  - what
- id: approve-direct
  source: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: function approve(address spender, uint256 amount) external virtual override returns (bool) { address owner
    = _msgSender(); _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: pause-gate
  source: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBaseUpg.sol
  line: 179
  has: ) internal virtual override whenNotPaused {}
  says: the pause gates token movements only; approve and permit do not reach it
  for:
  - notes
- id: team
  source: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Upg.sol
  line: 12
  has: Pendle's ERC20 implementation
  says: the code names Pendle as the team that wrote it
  for:
  - project
- id: permit-sel
  selector: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - what
- id: approve-sel
  selector: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  fn: approve(address,uint256)
  says: approve is in the deployed code
  for:
  - evidence-2
  - what
- id: no-1271
  bytecode: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
  - what
- id: not-paused
  call: '0xd7df7e085214743530aff339afc420c7c720bfa7'
  fn: paused()(bool)
  is: false
  says: the token is not paused at the block
  for:
  - notes
- id: supply
  call: '0xd7df7e085214743530aff339afc420c7c720bfa7'
  fn: totalSupply()(uint256)
  is: 40831786998508470507
  says: about 41 shares are outstanding at the block
  for:
  - what
- id: self-balance
  call: '0xd7df7e085214743530aff339afc420c7c720bfa7'
  fn: balanceOf(address)(uint256)
  args:
  - '0xd7df7e085214743530aff339afc420c7c720bfa7'
  is: 0
  says: this contract holds none of its own shares
  for:
  - notes
- id: symbol
  call: '0xd7df7e085214743530aff339afc420c7c720bfa7'
  fn: symbol()(string)
  is: SY-zs-weETH
  says: the token's symbol at the block
  for:
  - what
- id: permit-tx
  tx: '0x74ccdce091ba37c0de9157b92f2b1114faaa897db5d089c3d89b60ebd726f4cd'
  to: '0xd7df7e085214743530aff339afc420c7c720bfa7'
  ok: true
  says: a holder's permit call went to this address and succeeded
  for:
  - evidence-3
- id: permit-nonce
  call: '0xd7df7e085214743530aff339afc420c7c720bfa7'
  fn: nonces(address)(uint256)
  args:
  - '0xF89B5f360fc018FCF6833600f8A7AB81D2A59E9c'
  is: 1
  says: that holder has used one permit
  for:
  - evidence-3
- id: permit-log
  logs: '0xd7df7e085214743530aff339afc420c7c720bfa7'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  topics:
  - '0x000000000000000000000000f89b5f360fc018fcf6833600f8a7ab81d2a59e9c'
  from: 19820310
  to: 19820310
  count: 1
  says: the contract emitted one Approval for that holder in that block
  for:
  - evidence-3
- id: impl-slot
  storage: '0xd7df7e085214743530aff339afc420c7c720bfa7'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70'
  says: the proxy points at the implementation whose source is cited
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-d7df7e08, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-62, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY share token, verified. permit recovers the holder with ECDSA only (neither ERC-1271 selector
    is present), so a holder whose account takes real code loses it while approve stays open; nothing locked, not
    paused, 376 calls in 90 days. PQ-19, INFORMATIONAL. whose left empty because the address holds nothing (its
    weETH sits in Zircuit''s staking contract); project pendle rests on the source comment only. The permit evidence
    is a May 2024 transaction, so the notice rests on the live code path. Refuter re-read the permit and approve
    paths and agreed.'
- who: "reader-62"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA and requires the recovered address to equal the holder (PendleERC20PermitUpg.sol:51-52), the runtime has neither ERC-1271 selector, and approve from the account stays open (PendleERC20Upg.sol:144-146), so only a holder's own migration loses the gasless approval."
  claims: "93337aa67302bd6664299f5adeaebd496ba65d5f927502f32620c4cc98fb1df8"
related: []
---

## What happens

SY-zs-weETH is a share token with about 41 shares outstanding; a holder approves a spender by permit or by a direct call. The permit recovers the signer with ECDSA and must equal the holder. A holder whose account takes real code loses permit and keeps approve; an EIP-7702 delegation still works.

## Evidence

- [permit](https://etherscan.io/address/0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70#code) sets the caller's own allowance without a signature.
- [This transaction](https://etherscan.io/tx/0x74ccdce091ba37c0de9157b92f2b1114faaa897db5d089c3d89b60ebd726f4cd) used permit to set a holder's allowance to zero; that holder's nonce is 1.

## Reviewer notes

### Mechanism

The address is an ERC-1967 proxy; the code that runs is the implementation at 0xe2713ea76ffcbf09ab161c5769ae55dfc286cc70 (PendleZtakeWeETHSY). permit (PendleERC20PermitUpg.sol lines 44-55) hashes the EIP-712 Permit struct with the holder's nonce, recovers the signer with OpenZeppelin ECDSA.recover (the ecrecover precompile at ECDSA.sol line 139; a zero result becomes InvalidSignature, and recover reverts on it at line 153) and requires the recovered address to equal the owner named in the call, then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20Upg.sol lines 144-148) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. Nothing in the permit body asks the holder's account, and neither ERC-1271 selector is in the runtime code. The owner's pause sits in _beforeTokenTransfer (SYBaseUpg.sol line 179), which neither permit nor approve reaches, and paused() is false at the block. At the block the token has about 41 shares outstanding, none of them held by the contract itself.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 or code-test path for a holder with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas, so the extra recovery gas does not fail this call.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer, which neither function calls, and paused() is false at the block.
- Ruled out: a signature another party holds and the contract rechecks later: the only recovery in the code is permit, used in the call that sets the allowance.
- Ruled out: a sender-gas-limit failure: the dossier lists no replay of this code, so none is claimed here.
- Ruled out: this address unused: it is a live proxy with 376 calls in the last 90 days (last at block 26,437,883); the row covers a second address with this code, which is its own row.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

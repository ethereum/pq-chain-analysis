---
id: pendleweethsy-ac004788-signed-shortcut-lost
format: 2
title: SY-weETH permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xac0047886a985071476a1186be89222659970d65'
  name: PendleWEEthSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xac0047886a985071476a1186be89222659970d65#code
  copies: 1
  upgradeable: 'no'
  admin: '0x2ad631f72fb16d91c4953a7f4260a97c2fe2f31e'
value:
  usd: 1825986
  whose: users
  basis: held
activity:
  txs_90d: 1437
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: permit-recover
  source: '0xac0047886a985071476a1186be89222659970d65'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  lines:
  - 49
  - 50
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xac0047886a985071476a1186be89222659970d65'
  file: contracts/pendle/contracts/core/erc20/PendleERC20Permit.sol
  line: 52
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xac0047886a985071476a1186be89222659970d65'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 139
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result is an error that reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xac0047886a985071476a1186be89222659970d65'
  file: contracts/pendle/contracts/core/erc20/PendleERC20.sol
  lines:
  - 129
  - 133
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0xac0047886a985071476a1186be89222659970d65'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  lines:
  - 47
  - 52
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens and mint shares to the receiver
  for:
  - what
  - whose
- id: pause-gate
  source: '0xac0047886a985071476a1186be89222659970d65'
  file: contracts/pendle/contracts/core/StandardizedYield/SYBase.sol
  line: 170
  has: internal virtual override whenNotPaused {}
  says: the pause gates only token movements, not approve
  for:
  - notes
- id: name
  call: '0xac0047886a985071476a1186be89222659970d65'
  fn: name()(string)
  is: SY ether.fi weETH
  says: the token's name at the block
  for:
  - what
- id: yield-token
  call: '0xac0047886a985071476a1186be89222659970d65'
  fn: yieldToken()(address)
  is: '0xCd5fE23C85820F7B72D0926FC9b05b43E359b7ee'
  says: the token's yield token is ether.fi weETH
  for:
  - what
- id: supply
  call: '0xac0047886a985071476a1186be89222659970d65'
  fn: totalSupply()(uint256)
  is: '913534109200783512870'
  says: the shares outstanding at the block
  for:
  - whose
- id: backing
  call: '0xcd5fe23c85820f7b72d0926fc9b05b43e359b7ee'
  fn: balanceOf(address)(uint256)
  args:
  - '0xac0047886a985071476a1186be89222659970d65'
  is: '913534109200783512870'
  says: 'the weETH held equals the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: not-paused
  call: '0xac0047886a985071476a1186be89222659970d65'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xac0047886a985071476a1186be89222659970d65'
  has: 1626ba7e
  absent: true
  says: the runtime code has no ERC-1271 selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xac0047886a985071476a1186be89222659970d65'
  has: 20c13b0b
  absent: true
  says: the runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
- id: permit-sel
  selector: '0xac0047886a985071476a1186be89222659970d65'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed code
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-ac004788, the row's refuter
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-02
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY ether.fi weETH (PendleWEEthSY, verified, not a proxy, not paused): permit (PendleERC20Permit
    49-50) requires ECDSA.recover == owner with no ERC-1271 selector; approve sets the caller''s own allowance with
    no signature, and the pause gates neither. Re-rated LOW -> INFORMATIONAL PQ-19 migration notice, impact liveness:
    a holder who moves its account to real code loses permit only. Holds 913.53 weETH, equal to shares outstanding:
    holders'' funds. Consistent with the filed SY-stETH, SY-sUSDe and SY-sUSDS cards. Refuter agreed with no objection
    (it reported one read-only git log, against its brief; nothing changed).'
related: []
---

## What happens

This Pendle token wraps ether.fi weETH and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xac0047886a985071476a1186be89222659970d65#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

permit (PendleERC20Permit.sol lines 34-53) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at ECDSA.sol line 139; a zero result is an error and recover reverts, line 151-153) and requires it to equal the owner named in the call (line 50), then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20.sol lines 129-133) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. The token is SY ether.fi weETH: deposit (SYBase.sol lines 38-54) takes the depositor's tokens and mints shares to the receiver; its yield token is weETH, and the weETH it holds equals the shares outstanding at the block. Permit is the only signature check in the code.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer (SYBase.sol line 170), which approve and permit do not call, and paused() is false at the block.
- Ruled out: a signature another party relies on: a permit only sets an allowance, and the holder can void an outstanding one by approving again or moving its balance.
- Ruled out: a proxy or upgrade: the tool reads no proxy and the address is not upgradeable; the dossier lists no other address running this code.
- Ruled out: consistency with the filed SY cards (SY-stETH, SY-sUSDe, SY-sUSDS): same PendleERC20Permit code and the same reading.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-02: reviewed again and rewritten from checks that were re-run.

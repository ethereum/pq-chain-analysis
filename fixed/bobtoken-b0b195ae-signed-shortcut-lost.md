---
id: bobtoken-b0b195ae-signed-shortcut-lost
format: 2
title: BOB token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only for a holder that moves its account to real code, who keeps approve and transfer.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xb0b195aefa3650a6908f15cdac7d92f8a5791b0b'
  name: BobToken
  code: verified
  code_url: https://etherscan.io/address/0x4bf3c45e35f51a79261db75236d4d9b717175505#code
  proxy_of: '0x4bf3c45e35f51a79261db75236d4d9b717175505'
  copies: 1
  upgradeable: 'yes'
  admin: '0xd4a3d9ca00fa1fd8833d560f9217458e61c446d8'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Upgrade permit to ask holders whose accounts have real code through ERC-1271; until then those holders use
  approve.
evidence_level: source
checks:
- id: name
  source: '0x4bf3c45e35f51a79261db75236d4d9b717175505'
  file: src/BobToken.sol
  line: 37
  has: return "BOB";
  says: the token's name in code is BOB
  for:
  - what
- id: recover
  source: '0x4bf3c45e35f51a79261db75236d4d9b717175505'
  file: src/token/ERC20Permit.sol
  line: 133
  has: 'require(_holder == ECDSA.recover(digest, _v, _r, _s), "ERC20Permit: invalid ERC2612 signature");'
  says: permit and receiveWithPermit accept only a signature that ECDSA-recovers to the holder
  for:
  - evidence-1
  - justification
  - what
- id: recover-salted
  source: '0x4bf3c45e35f51a79261db75236d4d9b717175505'
  file: src/token/ERC20Permit.sol
  line: 156
  has: 'require(_holder == ECDSA.recover(digest, _v, _r, _s), "ERC20Permit: invalid signature");'
  says: receiveWithSaltedPermit accepts only a signature that ECDSA-recovers to the holder
  for:
  - evidence-1
- id: deadline
  source: '0x4bf3c45e35f51a79261db75236d4d9b717175505'
  file: src/token/ERC20Permit.sol
  lines:
  - 126
  - 128
  has: 'require(block.timestamp <= _deadline, "ERC20Permit: expired permit");'
  says: the signed path checks a deadline and takes the holder's next nonce
  for:
  - what
- id: receive
  source: '0x4bf3c45e35f51a79261db75236d4d9b717175505'
  file: src/token/ERC20Permit.sol
  line: 87
  has: _transfer(_holder, msg.sender, _value);
  says: receiveWithPermit moves the holder's tokens to the caller
  for:
  - what
- id: ozrecover
  source: '0x4bf3c45e35f51a79261db75236d4d9b717175505'
  file: lib/@openzeppelin/contracts/contracts/utils/cryptography/ECDSA.sol
  lines:
  - 171
  - 173
  has: if (signer == address(0)) {
  says: ECDSA.recover treats a zero recovery as an invalid signature and reverts
  for:
  - what
- id: approve
  source: '0x4bf3c45e35f51a79261db75236d4d9b717175505'
  file: src/token/BaseERC20.sol
  lines:
  - 36
  - 37
  has: _approve(msg.sender, spender, amount);
  says: approve sets an allowance by a direct call from the holder
  for:
  - action
  - justification
  - what
- id: transfer
  source: '0x4bf3c45e35f51a79261db75236d4d9b717175505'
  file: src/token/BaseERC20.sol
  lines:
  - 31
  - 32
  has: _transfer(msg.sender, to, amount);
  says: transfer moves the holder's tokens by a direct call
  for:
  - justification
  - what
- id: fallback
  source: '0xb0b195aefa3650a6908f15cdac7d92f8a5791b0b'
  file: src/proxy/EIP1967Proxy.sol
  line: 95
  has: let result := delegatecall(gas(), impl, 0, calldatasize(), 0, 0)
  says: the proxy runs the implementation's code on its own storage
  for:
  - evidence-2
- id: upgrade
  source: '0xb0b195aefa3650a6908f15cdac7d92f8a5791b0b'
  file: src/proxy/EIP1967Proxy.sol
  line: 64
  has: function upgradeTo(address _implementation) external onlyAdmin {
  says: the proxy admin can replace the implementation
  for:
  - action
  - evidence-2
- id: impl-slot
  storage: '0xb0b195aefa3650a6908f15cdac7d92f8a5791b0b'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x4bf3c45e35f51a79261db75236d4d9b717175505'
  says: the proxy runs the BobToken implementation at the block
  for:
  - evidence-2
  - what
- id: admin-slot
  storage: '0xb0b195aefa3650a6908f15cdac7d92f8a5791b0b'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0xd4a3d9ca00fa1fd8833d560f9217458e61c446d8'
  says: the proxy admin is 0xd4a3…46d8
  for:
  - action
  - evidence-2
- id: admin-code
  code: '0xd4a3d9ca00fa1fd8833d560f9217458e61c446d8'
  is: contract
  says: the proxy admin is a contract account
  for:
  - action
- id: domain
  call: '0xb0b195aefa3650a6908f15cdac7d92f8a5791b0b'
  fn: DOMAIN_SEPARATOR()(bytes32)
  args: []
  is: '0x89ae8e5c4b66ead9633eda9b816caf7be1b63c83da93250c795d803856f7c588'
  says: permit signatures are bound to this proxy (name BOB, version 1, chain 1)
  for:
  - what
- id: sel-permit
  selector: '0x4bf3c45e35f51a79261db75236d4d9b717175505'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation's code has permit
  for:
  - notes
- id: no1271
  bytecode: '0x4bf3c45e35f51a79261db75236d4d9b717175505'
  has: 1626ba7e
  absent: true
  says: the implementation never asks ERC-1271
  for:
  - evidence-1
  - what
- id: no1271-shifted
  bytecode: '0x4bf3c45e35f51a79261db75236d4d9b717175505'
  has: 0b135d3f
  absent: true
  says: nor in the shifted form some compilers emit
  for:
  - evidence-1
  - what
- id: no-pause
  selector: '0x4bf3c45e35f51a79261db75236d4d9b717175505'
  fn: paused()
  absent: true
  says: the implementation has no paused() switch
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-b0b195ae, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-119, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19 (confirmed): the BOB token proxy runs BobToken 0x4bf3c45e35f51a79261db75236d4d9b717175505,
    whose permit and receive-with-permit functions accept only the holder''s ECDSA signature; approve and transfer
    stay open. Live, with no pause. The refuter agreed; the card check accepted.'
- who: "reader-119"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit/receiveWithPermit/receiveWithSaltedPermit require _holder == ECDSA.recover (ERC20Permit.sol:133,156), no 1271; approve/transfer/transferFrom stay (BaseERC20.sol:31-45); proxy upgradeable"
  claims: "09bad358f4ff8a9a0f80a489f36110096327baba82201c5f95d7f21d5473f931"
related: []
---

## What happens

This BOB token approves a spender, or pays it, on the holder's ECDSA signature; permit checks a deadline and a nonce, and no pause stands in its way. A holder whose account takes real code can no longer sign it; an EIP-7702 delegation keeps working, and approve and transfer still do.

## Evidence

- [permit](https://etherscan.io/address/0x4bf3c45e35f51a79261db75236d4d9b717175505#code) and receiveWithPermit require the holder to equal ECDSA.recover of the signature, with no ERC-1271 path.
- [This proxy](https://etherscan.io/address/0xb0b195aefa3650a6908f15cdac7d92f8a5791b0b#code) runs that code, and its admin can upgrade it.

## Reviewer notes

### Mechanism

The proxy's fallback delegatecalls the implementation in the EIP-1967 slot. permit, receiveWithPermit and receiveWithSaltedPermit call _checkPermit or _checkSaltedPermit (ERC20Permit.sol 115-157): a deadline, nonces[_holder]++, an EIP-712 digest under this proxy's domain, and require(_holder == ECDSA.recover(...)). ECDSA.recover turns a zero result into a revert, so under EIP-8151 a holder with real code fails; an EIP-7702 delegation still recovers. permit then sets the allowance; the receive variants move the holder's tokens to the caller. The direct twins are approve, increaseAllowance, transfer and transferFrom (BaseERC20.sol). No pause, phase or cap exists on the path; the only per-account stop is the blocklist freeze, which blocks transfers of a frozen holder. The admin (EIP-1967 admin slot, a contract at the block) can upgradeTo; the owner has no function on this path.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: none in the source (no isValidSignature), and the selector is absent from the implementation's bytecode in both forms.
- Ruled out: PQ-16 or PQ-17: the recovered address is compared with the holder named in the call, and every signed act has a direct twin (approve, transfer, transferFrom).
- Ruled out: a not-in-use address: this is the proxy that holds the token's state; the implementation's own verdict does not decide it.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

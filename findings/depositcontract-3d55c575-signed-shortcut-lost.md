---
id: depositcontract-3d55c575-signed-shortcut-lost
format: 2
title: NRT token permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost; approve() still works, and NRT has no supply and no mint today.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x3d55c57539a37e078158ab387c2e169958b9d0ca'
  name: DepositContract
  code: verified
  code_url: https://etherscan.io/address/0xabb6ec7a5c42e117c36b9ec1309170454a7ff458#code
  proxy_of: '0xabb6ec7a5c42e117c36b9ec1309170454a7ff458'
  copies: 2
  family: 611127e4047219efe8d7a82ea476ff7c
  upgradeable: 'yes'
  admin: '0xa56c53f8b9ca78a21720d3deb4d0cdc2ac648c3e'
value:
  usd: 90
  whose: operator
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell NRT holders whose accounts take real code to call approve() directly; permit no longer accepts them.
evidence_level: source
checks:
- id: permit
  source: '0xabb6ec7a5c42e117c36b9ec1309170454a7ff458'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/extensions/ERC20PermitUpgradeable.sol'
  lines:
  - 66
  - 71
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA, requires it to equal owner, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: ecrecover
  source: '0xabb6ec7a5c42e117c36b9ec1309170454a7ff458'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 148
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is a plain ecrecover, with no ERC-1271 fallback
  for:
  - what
- id: approve
  source: '0xabb6ec7a5c42e117c36b9ec1309170454a7ff458'
  file: '@openzeppelin/contracts-upgradeable/token/ERC20/ERC20Upgradeable.sol'
  lines:
  - 150
  - 152
  has: _approve(owner, spender, value);
  says: approve sets the caller's allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0x3d55c57539a37e078158ab387c2e169958b9d0ca'
  fn: totalSupply()(uint256)
  is: '0'
  says: no NRT exists at the block
  for:
  - justification
  - what
- id: nomint
  selector: '0xabb6ec7a5c42e117c36b9ec1309170454a7ff458'
  fn: mint(address,uint256)
  absent: true
  says: the implementation has no mint function
  for:
  - justification
  - what
- id: admin-owner
  call: '0xa56c53f8b9ca78a21720d3deb4d0cdc2ac648c3e'
  fn: owner()(address)
  is: '0x3d67ABCb8582D93E34b33270fbb51B82Cb0Bea0F'
  says: the proxy admin is owned by this account, which can upgrade the proxy
  for:
  - what
- id: deposit
  source: '0xabb6ec7a5c42e117c36b9ec1309170454a7ff458'
  file: contracts/DepositContract.sol
  lines:
  - 43
  - 47
  has: IERC20(usdtToken).safeTransferFrom(_msgSender(), address(this), amount);
  says: deposit takes USDT from the payer and keeps it here, forwarding a fee share to platToken
  for:
  - whose
- id: withdraw-token
  source: '0xabb6ec7a5c42e117c36b9ec1309170454a7ff458'
  file: contracts/common/ControllableUpgradeable.sol
  lines:
  - 63
  - 64
  has: IERC20(token).transfer(recipient, amount);
  says: the owner can move any token this contract holds
  for:
  - whose
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x3d55c57539a37e078158ab387c2e169958b9d0ca'
  is: '90000000'
  says: the contract holds 90 USDT, the only token it ever received
  for:
  - whose
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x3d55c57539a37e078158ab387c2e169958b9d0ca'
  is: '0'
  says: the contract holds no ETH
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-3d55c575, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-41, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Deposit contract proxy 0x3d55c575: NRT''s permit recovers the holder with ECDSA only, no ERC-1271
    path, while approve() sets the same allowance directly. INFORMATIONAL PQ-19. Path dormant at the block: NRT''s
    totalSupply is 0 and the implementation has no mint selector (deposit only moves USDT); only an upgrade through
    ProxyAdmin 0xa56c, owned by the live account 0x3d67, could add one. Holds 90 USDT (its only received token)
    and no ETH, the operator''s. Refuter agreed; no corrections.'
- who: "reader-41"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers with ECDSA only (ERC20PermitUpgradeable.sol:66-71) beside approve (ERC20Upgradeable.sol:150); dormant: totalSupply 0, no mint or _mint in source"
  claims: "eb97181e30ab365eae446889ed4956f00f4e36b80a1c86a0037d68e9cd5e6e9b"
related: []
---

## What happens

NRT's permit sets an allowance from the holder's ECDSA signature, without ERC-1271. A holder whose account takes real code loses permit and keeps approve(); an EIP-7702 delegation still works. The path is dormant: NRT's supply is zero and nothing mints it unless the proxy admin's owner upgrades it.

## Evidence

- [permit](https://etherscan.io/address/0xabb6ec7a5c42e117c36b9ec1309170454a7ff458#code) recovers the signer with ECDSA and requires it to equal the owner before setting the allowance.
- [approve](https://etherscan.io/address/0xabb6ec7a5c42e117c36b9ec1309170454a7ff458#code) sets the same allowance for the caller with no signature.

## Reviewer notes

### Mechanism

The proxy runs DepositContract (an ERC20PermitUpgradeable token named NRT). permit (ERC20PermitUpgradeable, lines 62-71) builds the EIP-712 hash, calls ECDSA.recover, which calls ecrecover (ECDSA.sol line 148), and reverts unless the recovered address equals owner; it never asks the owner's code (no ERC-1271). approve (ERC20Upgradeable line 150) sets the same allowance for msg.sender. Under EIP-8151 a holder with real code recovers nothing, so permit reverts for it; approve stays open. deposit (DepositContract lines 43-47) pulls USDT from the caller and forwards 10% (PLATFREE 100000 of 1000000) to platToken; the rest stays here, and the owner takes it out with withdraw(token, recipient, amount). Nothing mints NRT: no mint selector in the implementation and no _mint call in its contracts; totalSupply is 0 at the block, so a permit today grants an allowance over no tokens. The proxy's admin is a ProxyAdmin whose owner is an EOA with nonce 16, which can upgrade.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for holders with code: permit calls only ECDSA.recover (lines 62-71).
- Ruled out: a rated issue: no gas is fixed for the recovery (ECDSA uses a plain ecrecover), and no other party holds a signature that is checked later; nothing fails with nobody migrating.
- Ruled out: implementation in use alone: the implementation's owner and initializer slot are zero; this proxy is the address in use (owner set, USDT held).
- Ruled out: holdings: Etherscan lists only USDT transfers to this address (100 USDT in, 10 out at block 21,159,136); balanceOf reads 90 USDT and the ETH balance is 0. The owner can move both out with withdraw (lines 55-74).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

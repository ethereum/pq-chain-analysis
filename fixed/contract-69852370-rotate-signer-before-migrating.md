---
id: contract-69852370-rotate-signer-before-migrating
format: 2
title: Wallet's vault moves stop if its admins move their accounts to real code
status: candidate
severity: INFORMATIONAL
justification: Breaks only if an admin moves to real code; an admin can add a new key by a direct call first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x6985237077196c3a141f2c48ffb39da798bc4f84'
  code: bytecode
  code_url: https://etherscan.io/address/0x6985237077196c3a141f2c48ffb39da798bc4f84#code
  proxy_of: '0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba'
  copies: 2
  family: 0950bddaf7abf7ba519cec0d43f4b233
value:
  usd: 5
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Add a new admin key with addWhitelistAdmin before moving an admin's account to real code.
evidence_level: bytecode
checks:
- id: clone
  bytecode: '0x6985237077196c3a141f2c48ffb39da798bc4f84'
  has: 363d3d373d3d3d363d73d22bfbadf17aaf993cfa18daf33b995a6f6882ba5af4
  says: the address is a minimal clone that runs the code at 0xd22b...82ba
  for:
  - notes
- id: sel-vd
  selector: '0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba'
  fn: vaultDeposit(address,address,uint256,uint256,bytes)
  says: the code has vaultDeposit
  for:
  - what
- id: sel-vw
  selector: '0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba'
  fn: vaultWithdraw(address,uint256,address,uint256,bytes)
  says: the code has vaultWithdraw
  for:
  - what
- id: rec-vd
  bytecode: '0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba'
  has: 6116a3565b90506001600160a01b03811661136857604051600160e51b62461bcd02815260040161048190612643565b6113718161102356
  says: vaultDeposit recovers the signer, reverts on zero and passes the signer to the admin check
  for:
  - evidence-1
  - justification
  - what
- id: rec-vw
  bytecode: '0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba'
  has: 6116a3565b90506001600160a01b038116610ad857604051600160e51b62461bcd02815260040161048190612643565b610ae18161102356
  says: vaultWithdraw recovers the signer, reverts on zero and passes the signer to the admin check
  for:
  - evidence-1
  - what
- id: admins
  bytecode: '0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba'
  has: 5b600061068160668363ffffffff6115961656
  says: the admin check reads the role mapping at slot 0x66
  for:
  - evidence-1
- id: ecrec
  bytecode: '0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba'
  has: 5b600186828585604051
  says: the recovery calls precompile 0x01 (ecrecover)
  for:
  - evidence-1
  - what
- id: no1271
  selector: '0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - what
- id: no1271old
  selector: '0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code never asks a signer through the legacy ERC-1271 interface
  for:
  - what
- id: add-admin
  bytecode: '0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba'
  has: 5b610f26610393611502565b610f4557604051600160e51b62461bcd02815260040161048190612693565b6104938161173c56
  says: addWhitelistAdmin checks the caller is an admin, then adds the new admin
  for:
  - action
  - evidence-2
  - justification
- id: caller
  bytecode: '0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba'
  has: 5b339056
  says: the helper the admin checks use returns msg.sender
  for:
  - action
  - evidence-2
  - justification
- id: sel-add
  selector: '0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba'
  fn: addWhitelistAdmin(address)
  says: the code has addWhitelistAdmin
  for:
  - action
  - evidence-2
- id: renounce
  bytecode: '0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba'
  has: 5b6115f260668263ffffffff611943
  says: renounceWhitelistAdmin removes the caller from the admin mapping at slot 0x66
  for:
  - evidence-2
- id: sel-ren
  selector: '0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba'
  fn: renounceWhitelistAdmin()
  says: the code has renounceWhitelistAdmin
  for:
  - evidence-2
- id: vault
  call: '0x6985237077196c3a141f2c48ffb39da798bc4f84'
  fn: depositTokenAddressToYVault(address)(address)
  args:
  - '0xdac17f958d2ee523a2206206994597c13d831ec7'
  is: '0x2f08119c6f07c006695e079aafc638b8789faf18'
  says: USDT is paired with the vault 0x2f08...af18
  for:
  - what
- id: yname
  call: '0x2f08119c6f07c006695e079aafc638b8789faf18'
  fn: name()(string)
  is: yearn Tether USD
  says: the paired vault is yearn's USDT vault
  for:
  - what
- id: usdt
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x6985237077196c3a141f2c48ffb39da798bc4f84'
  is: 5000000
  says: the wallet holds 5 USDT
  for:
  - what
- id: admin
  call: '0x6985237077196c3a141f2c48ffb39da798bc4f84'
  fn: isWhitelistAdmin(address)(bool)
  args:
  - '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  is: true
  says: 0x259f...9bcf is an admin of this wallet
  for:
  - evidence-3
- id: admin-code
  code: '0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf'
  is: empty
  says: that admin has no code at the block
  for:
  - evidence-3
- id: init
  storage: '0x6985237077196c3a141f2c48ffb39da798bc4f84'
  slot: 0
  is: 1
  says: the clone is initialized
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-69852370, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-49, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: An unverified USDT/yUSDT vault wallet: vaultDeposit and vaultWithdraw recover the signer with
    ecrecover and accept only a whitelist admin; a live admin can add another with addWhitelistAdmin: migration
    notice, INFORMATIONAL (PQ-17), down from the study''s LOW. Bytecode evidence, a candidate; the refuter agreed.
    Reader: no correction.'
- who: "reader-49"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode checks show vaultDeposit/vaultWithdraw recover via ecrecover and require isWhitelistAdmin, no ERC-1271; addWhitelistAdmin is a direct msg.sender call; admin 0x259f... has no code"
  claims: "9147682872b8dbfd57b4b8fea8371511c8c2763cab0ac26d82a3c3a9c79077a8"
related: []
---

## What happens

This wallet deposits into and withdraws from the yearn USDT vault when one of its admins signs the move. An admin whose account takes real code can no longer sign; an EIP-7702 delegation keeps working. It holds 5 USDT.

## Evidence

- [vaultDeposit and vaultWithdraw](https://etherscan.io/address/0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba#code) recover the signer with ecrecover and require it to be an admin.
- [The same code](https://etherscan.io/address/0xd22bfbadf17aaf993cfa18daf33b995a6f6882ba#code) lets an admin add another admin by a direct call and leave with renounceWhitelistAdmin.
- [This account](https://etherscan.io/address/0x259f872a24bcc095ba1d9798b9c2c52423ca9bcf) is an admin of the wallet and has no code.

## Reviewer notes

### Mechanism

The address is a minimal clone of unverified code at 0xd22b...82ba. vaultDeposit (0xf1f4453a, body 0x12d7) and vaultWithdraw (0x6b8a7d31, body 0x0a4b) check that the vault and token are paired in storage (slots 0xcd/0xce; USDT and yUSDT are paired at the block), hash abi.encodePacked of three arguments and address(this) (0x16a3), apply the Ethereum signed-message prefix, recover with OpenZeppelin-style ECDSA (precompile 0x01 at 0x1a40), require a nonzero result and require isWhitelistAdmin(recovered) (mapping at slot 0x66, 0x1023). addSignedWhitelisted and addSignedWhitelistAdmin recover the same way (0x1819) and require an admin too. addWhitelistAdmin (0x0f1b) requires isWhitelistAdmin(msg.sender) and adds to slot 0x66 (0x173c); renounceWhitelistAdmin (0x0a34) removes the caller from slot 0x66 (0x15e1). An admin whose account takes real code still makes these direct calls, so it can add a fresh key even after migrating.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: an ERC-1271 path for admins with code: neither 0x1626ba7e nor 0x20c13b0b is in the code.
- Ruled out: an unused implementation: this address is an initialized clone (slot 0 is 1), has an admin and holds USDT.
- Ruled out: a closed path: the USDT and yUSDT vault pair is set, the initializer cannot run again, and the admin 0x259f... has no code.
- Ruled out: a fixed gas amount: the recovery forwards all remaining gas (GAS before STATICCALL at 0x1a73).
- Ruled out: a direct-call alternative to the vault moves: no vault deposit or withdrawal function checks msg.sender instead of a signature; withdrawERC20 and withdrawETH need a whitelisted caller and withdrawAllAdmin an admin caller, which a migrated admin can still use.
- Ruled out: other admins than 0x259f...: the admin set is a mapping and only WhitelistAdminAdded logs list it; the card claims no admin count.
- Ruled out: the 2020 vaultDeposit 0xa7e015a3... sent by the admin failed, so it is not cited as a working use.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

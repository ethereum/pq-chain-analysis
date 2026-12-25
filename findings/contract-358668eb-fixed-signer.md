---
id: contract-358668eb-fixed-signer
format: 2
title: Users cannot withdraw if the fixed signer's account takes real code
status: candidate
severity: CRITICAL
justification: The signer key is fixed and cannot be replaced; if its account takes real code, vouchers fail and
  the balance locks.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  code: bytecode
  code_url: https://etherscan.io/address/0x358668ebd1b69b4fbf1706ee1ac68e88578013bc#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 1
  basis: held
activity: {}
impact: funds-locked
unfixed: third-party
action: Keep the signer's account an EOA or an EIP-7702 delegation, or move the contract's balance to a new deployment
  before it takes real code.
evidence_level: bytecode
checks:
- id: code-size
  code: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  is: contract
  bytes: 7873
  says: the address runs 7,873 bytes of code at the block
  for:
  - notes
- id: signer-slot
  storage: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x000000000000000000000000f82036bfb8ae89c5f71422d39acd41a5ca99f3bd'
  says: slot 0 holds the signer address 0xf82036bf…
  for:
  - evidence-1
  - justification
  - what
- id: signer
  call: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  fn: signer()(address)
  is: '0xf82036bfB8ae89C5f71422d39aCd41A5cA99f3BD'
  says: signer() returns 0xf82036bf… at the block
  for:
  - what
- id: ecrecover
  bytecode: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  has: 6001868285856040515f8152602001604052604051610aed9493929190611c27565b6020604051602081039080840390855afa158015610b0d573d5f5f3e3d5ffd5b50505060206040510351
  says: recoverSigner calls the 0x01 precompile with all gas and reads the recovered address
  for:
  - evidence-1
  - justification
  - what
- id: verify-cmp
  bytecode: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  has: 5f5f9054906101000a900473ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff166103a18285610ab8565b73ffffffffffffffffffffffffffffffffffffffff161491505092915050
  says: verify reads slot 0 and compares it with the address recoverSigner returns
  for:
  - evidence-1
  - what
- id: nonce-write
  bytecode: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  has: 6001805f3373ffffffffffffffffffffffffffffffffffffffff1673ffffffffffffffffffffffffffffffffffffffff1681526020019081526020015f205f828254610a9e91906117f7565b925050819055
  says: the only storage write is the nonce increment in the mapping at slot 1
  for:
  - evidence-1
  - justification
  - what
- id: no-proxy
  storage: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero, so the address is not a proxy
  for:
  - what
- id: no-upgrade
  selector: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgradeTo function
  for:
  - justification
  - what
- id: no-setsigner
  selector: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  fn: setSigner(address)
  absent: true
  says: the code has no setSigner function
  for:
  - evidence-1
  - justification
  - what
- id: no-updatesigner
  selector: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  fn: updateSigner(address)
  absent: true
  says: the code has no updateSigner function
  for:
  - what
- id: withdraw-sel
  selector: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  fn: withdraw(address,uint256,uint256,uint256,string,string,bytes)()
  says: the code exposes withdraw with a signature argument
  for:
  - what
- id: withdraw-bad
  call: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  fn: withdraw(address,uint256,uint256,uint256,string,string,bytes)()
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - '100'
  - '0'
  - '2000000000'
  - a
  - b
  - '0x1111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111111'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Invalid signature
  says: a withdrawal voucher signed by another key is refused
  for:
  - evidence-2
- id: withdraw-open
  call: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  fn: withdraw(address,uint256,uint256,uint256,string,string,bytes)()
  args:
  - '0xdAC17F958D2ee523a2206206994597C13D831ec7'
  - '100'
  - '0'
  - '2000000000'
  - a
  - b
  - '0x6bdb6ad5477c34e7b5eb7f60c6c4fa8efda9583ede431b5b672f5dc968f1dba97a2d49f74b9ad64ab0a144647afc815096ea31cd63a77e35b52af022b77ba6251b'
  from: '0x70997970C51812dc3A010C7d01b50e0d17dc79C8'
  override:
    '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: 0x
  says: with the signer slot set to the signing key, the same voucher succeeds and pays 100 USDT
  for:
  - evidence-2
  - what
- id: verify-open
  call: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  fn: verify(bytes32,bytes)(bool)
  args:
  - '0x14aa02029313dae0888db3b93f10188b9563a1f50076e5bcc99d02f6a83050f0'
  - '0x6bdb6ad5477c34e7b5eb7f60c6c4fa8efda9583ede431b5b672f5dc968f1dba97a2d49f74b9ad64ab0a144647afc815096ea31cd63a77e35b52af022b77ba6251b'
  override:
    '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc':
      stateDiff:
        '0x0000000000000000000000000000000000000000000000000000000000000000': '0x00000000000000000000000070997970c51812dc3a010c7d01b50e0d17dc79c8'
  is: true
  says: verify returns true when the recovered address equals the signer slot
  for:
  - notes
- id: usdt-bal
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: balanceOf(address)(uint256)
  args:
  - '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  is: '622761'
  says: the contract holds 622,761 units of USDT
  for:
  - evidence-3
  - justification
- id: usdt-dec
  call: '0xdac17f958d2ee523a2206206994597c13d831ec7'
  fn: decimals()(uint8)
  is: 6
  says: USDT has 6 decimals
  for:
  - evidence-3
- id: signer-code
  code: '0xf82036bfb8ae89c5f71422d39acd41a5ca99f3bd'
  is: empty
  says: the signer account has no code at the block
  for:
  - action
  - evidence-3
  - what
- id: signer-nonce
  nonce: '0xf82036bfb8ae89c5f71422d39acd41a5ca99f3bd'
  is: 0
  says: the signer account has never sent a transaction
  for:
  - notes
- id: admin-getter
  call: '0x358668ebd1b69b4fbf1706ee1ac68e88578013bc'
  fn: contractAdmin()(address)
  is: '0x0C993cf9706507bB600282B6EE84A68900a5ce52'
  says: contractAdmin() returns an address that no function uses
  for:
  - notes
- id: eip-8151
  ref: https://github.com/ethereum/EIPs/blob/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: 'the amended EIP-8151 text: a recovery returns nothing for an account with real code, and its code can vouch'
  for:
  - action
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-358668eb, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Contract 0x358668eb: withdraw (selector 0x8dff17c5) recovers a signer with ecrecover over a hash
    and compares it with the signer stored in slot 0; passing sends the contract''s USDT to the caller. The runtime''s
    single SSTORE increments the nonces mapping at slot 1; no function or upgrade writes slot 0, the signer 0xf82036bfB8ae89C5f71422d39aCd41A5cA99f3BD
    has no code and nonce 0 at the block, and there is no ERC-1271 path. The contract holds 0.622761 USDT. INFORMATIONAL
    PQ-17 migration notice, unfixed third-party: users submit the signer''s voucher and cannot make it vouch if
    its account takes real code; an EIP-7702 delegation keeps working. The team keeps the signer account free of
    real code or moves the balance to a new deployment before it migrates. Refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: withdraw recovers a voucher signer with ecrecover and compares it with the signer in slot 0, which no function or upgrade changes; voucher holders submit the transaction and cannot make the signer vouch if its account takes real code (third-party)."
  claims: "0aab36719f1debe39fe8fa1c58a481d3dbe7804aa739ec35485d16868a1cde67"
- who: "skylenet:T-01a2acf2-d469-75d4-b0f4-48fbd72a2d30, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All 20 checks and the header facts re-ran ok, no other card covers it; the loser is not the key holder and no update, rescue or exit frees the funds: CRITICAL by R3/R4."
  claims: "1084d8d795e566ef110d8106a21fab5dfa06f964f1c85a93f50d0c39dbabf938"
related: []
---

## What happens

Withdrawals pay the caller the contract's USDT on a voucher signed by the stored signer. No function or upgrade changes that key. If the signer's account takes real code, its signatures stop recovering and voucher holders cannot withdraw; it cannot vouch in their transaction. EIP-7702 still works.

## Evidence

- The [code](https://etherscan.io/address/0x358668ebd1b69b4fbf1706ee1ac68e88578013bc#code) is unverified; ecrecover recovers the signer and the result is compared with the stored signer, which no function changes.
- At the block a voucher from another key is refused; the same call passes when the signer slot holds that key ([address](https://etherscan.io/address/0x358668ebd1b69b4fbf1706ee1ac68e88578013bc)).
- The [signer account](https://etherscan.io/address/0xf82036bfB8ae89C5f71422d39aCd41A5cA99f3BD) has no code at the block, and the contract holds 0.622761 USDT.

## Reviewer notes

### Mechanism

Unverified code, 7,873 bytes, not a proxy and no DELEGATECALL. signer() reads storage slot 0 (0xf82036bf…). withdraw(address,uint256,uint256,uint256,string,string,bytes) (selector 0x8dff17c5) requires nonces[msg.sender] == nonce (else 'Invalid nonce'), block.timestamp < deadline + 600 (else 'Transfer timeout'), then verify(getMessageHash(msg.sender, token, amount, nonce, deadline, s1, s2), signature) (else 'Invalid signature'). getMessageHash is keccak256(abi.encodePacked(...)) of those seven fields; verify prefixes the 32-byte hash with the Ethereum Signed Message header, recovers with the 0x01 precompile with all gas, and compares the result with slot 0. On success withdraw transfers amount of token to the caller and increments nonces[caller]. The runtime has one SSTORE (offset 0xaa4), the nonce increment in the mapping at slot 1; slot 0 is only read (offsets 0x315, 0x364). contractAdmin() (slot 4) is read by no function. No setter, no upgrade, no selfdestruct. Under EIP-8151 ecrecover returns nothing for a signer with real code, so verify returns false for every voucher; the voucher holder sends the transaction and cannot make the signer's account vouch, so the balance (0.622761 USDT) stays locked. An EIP-7702 delegation still recovers.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount on the recovery: the precompile is called with GAS (bytecode 0xafe, 5afa), so a price change does not stop it.
- Ruled out: An ERC-1271 path or a setter: the code has none; the single SSTORE (offset 0xaa4) writes the nonces mapping at slot 1, and slot 0 is only read.
- Ruled out: An admin or upgrade path: no proxy (EIP-1967 slot zero), no upgrade selector, and contractAdmin() is read by no function.
- Ruled out: Another exit for the contract's tokens: pay pulls the caller's tokens and forwards them to receiverA/receiverB and feeReceiver; it does not draw on the balance.
- Ruled out: A replay or real transaction: the dossier has no replay for this row and no transaction was cited.
- Ruled out: Dormancy: withdraw's guards are nonce equality, a deadline within 600 s of the block, the signature matching slot 0, and a nonzero token and amount; no pause, cap or role gate, and the signer is a live EOA (nonce 0), so the path is live at the block.

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.
- 2026-12-25: INFORMATIONAL to CRITICAL by R3/R4 (the owner, 2026-12-25): others' funds lock, and nothing frees them.

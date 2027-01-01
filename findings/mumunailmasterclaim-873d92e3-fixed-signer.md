---
id: mumunailmasterclaim-873d92e3-fixed-signer
format: 2
title: Claimers lose MUNM payouts if the fixed signing key's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Claimers submit vouchers signed by a fixed key; if its account takes real code it cannot vouch, and
  claims stop.
category: migration-notice
pattern: PQ-17
study: ecrecover-caller-census
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  name: MUMUNailMasterClaim
  code: bytecode
  code_url: https://etherscan.io/address/0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbd4a41ba5ed4a21529b150dbb526c2748de8ff10'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
unfixed: third-party
action: Move the MUNM out through withdrawFunds and deploy a replacement with a rotatable key before the key's account
  takes real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  is: contract
  bytes: 14578
  says: the address holds 14,578 bytes of contract code
  for:
  - upgradeable
- id: impl-slot
  storage: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 implementation slot is zero
  for:
  - upgradeable
- id: admin-slot
  storage: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 admin slot is zero
  for:
  - upgradeable
- id: beacon-slot
  storage: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  slot: '0xa3f0ad74e5423aebfd80d3ef4346578335a9a72aeaee59ff6cb3582b35133d50'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: the EIP-1967 beacon slot is zero
  for:
  - upgradeable
- id: slot0
  storage: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'slot 0 is zero: the paused flag is clear'
  for:
  - evidence-2
  - what
- id: slot1
  storage: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000001'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: 'slot 1 is 1: the reentrancy lock is free'
  for:
  - evidence-2
  - what
- id: slot5
  storage: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000005'
  is: '0x0000000000000000000057f2969f27438bc1241837405fea7822d7851e760001'
  says: slot 5 holds the key address in bits 16..175 and 1 in its lowest byte
  for:
  - evidence-2
  - justification
  - what
- id: slot6
  storage: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000006'
  is: '0x000000000000000000000000bd4a41ba5ed4a21529b150dbb526c2748de8ff10'
  says: slot 6 holds the owner address
  for:
  - admin
- id: slot19
  storage: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000013'
  is: '0x00000000000000000000000039bdeafcda9d9a612d217cbfa9e90bb28d4d1d23'
  says: slot 19 holds the withdraw address
  for:
  - action
- id: slot20
  storage: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  slot: '0x0000000000000000000000000000000000000000000000000000000000000014'
  is: '0x000000000000000000000000c6d4abdd9e04f033f35caa78775e801b2d7bb827'
  says: slot 20 holds the MUNM token address
  for:
  - what
- id: name
  call: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  fn: name()(string)
  is: MUMUNailMasterClaim
  says: name() returns MUMUNailMasterClaim
  for:
  - name
- id: paused
  call: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  fn: paused()(bool)
  is: false
  says: paused() is false at the block
  for:
  - evidence-2
  - what
- id: publickey
  call: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  fn: publicKey()(address)
  is: '0x57f2969f27438bc1241837405fea7822d7851e76'
  says: publicKey() returns the stored key at the block
  for:
  - evidence-2
  - what
- id: key-code
  code: '0x57f2969f27438bc1241837405fea7822d7851e76'
  is: empty
  says: the key's account has no code at the block
  for:
  - evidence-3
  - what
- id: key-nonce
  nonce: '0x57f2969f27438bc1241837405fea7822d7851e76'
  is: 0
  says: the key's account has never sent a transaction
  for:
  - evidence-3
  - what
- id: token-symbol
  call: '0xc6d4abdd9e04f033f35caa78775e801b2d7bb827'
  fn: symbol()(string)
  is: MUNM
  says: the token at slot 20 is MUNM
  for:
  - evidence-1
  - what
- id: token-decimals
  call: '0xc6d4abdd9e04f033f35caa78775e801b2d7bb827'
  fn: decimals()(uint8)
  is: 18
  says: MUNM has 18 decimals
  for:
  - notes
- id: token-balance
  call: '0xc6d4abdd9e04f033f35caa78775e801b2d7bb827'
  fn: balanceOf(address)(uint256)
  args:
  - '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  is: '1657000000000000000000'
  says: the contract holds 1,657 MUNM at the block
  for:
  - evidence-2
  - what
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  is: '0'
  says: the contract holds no ETH at the block
  for:
  - notes
- id: owner-pause
  call: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  data: '0x8456cb59'
  from: '0xbd4a41ba5ed4a21529b150dbb526c2748de8ff10'
  is: 0x
  says: pause() from the slot 6 owner succeeds
  for:
  - admin
- id: pause-random
  call: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  data: '0x8456cb59'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: Only the owner of this Contract could do It!
  says: pause() from another address reverts
  for:
  - admin
- id: withdraw-ok
  call: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  data: '0xc1075329000000000000000000000000c6d4abdd9e04f033f35caa78775e801b2d7bb827000000000000000000000000000000000000000000000059d37e90d676440000'
  from: '0x39bdeafcda9d9a612d217cbfa9e90bb28d4d1d23'
  is: 0x
  says: withdrawFunds moves all 1,657 MUNM to the withdraw address
  for:
  - action
- id: withdraw-random
  call: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  data: '0xc1075329000000000000000000000000c6d4abdd9e04f033f35caa78775e801b2d7bb827000000000000000000000000000000000000000000000059d37e90d676440000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: only withdrawer can call this
  says: withdrawFunds from another address reverts
  for:
  - action
- id: verifier-ok
  call: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  data: '0xbe46f4940000000000000000000000007e5f4552091a69125d5dfcb7b8c2659029395bdf0000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000412b195dde8d2399ad802c0172e6a6656034121d8736b7a9a3b2e3400edb3e3dac49bfbb65d8a64b67362929e9528a65337abb48710b1f6acc9a22b8ba480e83aa1b00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: the verifier returns true for a signature that recovers to the address passed in
  for:
  - what
- id: verifier-reject
  call: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  data: '0xbe46f49400000000000000000000000057f2969f27438bc1241837405fea7822d7851e760000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000006000000000000000000000000000000000000000000000000000000000000000412b195dde8d2399ad802c0172e6a6656034121d8736b7a9a3b2e3400edb3e3dac49bfbb65d8a64b67362929e9528a65337abb48710b1f6acc9a22b8ba480e83aa1b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: signErr1
  says: the verifier reverts signErr1 when the recovered signer is not the key passed in
  for:
  - justification
  - what
- id: verifier-zero
  call: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  data: '0xbe46f49400000000000000000000000057f2969f27438bc1241837405fea7822d7851e76000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b00000000000000000000000000000000000000000000000000000000000000'
  reverts_with: '0xf645eedf'
  says: the verifier rejects an invalid signature with ECDSAInvalidSignature
  for:
  - what
- id: claim-dummy
  call: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  data: '0xe229e6cb000000000000000000000000c6d4abdd9e04f033f35caa78775e801b2d7bb8270000000000000000000000000000000000000000000000008ac7230489e8000000000000000000000000000000000000000000000000000000000000075bcd15000000000000000000000000000000000000000000000000000000003b9ac9ff00000000000000000000000000000000000000000000000000000000000000e0000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000001800000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000001b0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000'
  from: '0x00000000000000000000000000000000000000aa'
  reverts_with: '0xfce698f7'
  says: a claim call with an invalid signature reverts in signature recovery
  for:
  - notes
- id: sel-pubkey
  selector: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  fn: publicKey()
  says: the dispatcher has the publicKey() selector
  for:
  - notes
- id: sel-paused
  selector: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  fn: paused()
  says: the dispatcher has the paused() selector
  for:
  - notes
- id: sel-pause
  selector: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  fn: pause()
  says: the dispatcher has the pause() selector
  for:
  - notes
- id: sel-withdraw
  selector: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  fn: withdrawFunds(address,uint256)
  says: the dispatcher has the withdrawFunds(address,uint256) selector
  for:
  - notes
- id: sel-name
  selector: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  fn: name()
  says: the dispatcher has the name() selector
  for:
  - notes
- id: sel-claim1
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 63e229e6cb
  says: the dispatcher has the single-claim selector 0xe229e6cb
  for:
  - evidence-1
  - what
- id: sel-claim2
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 633bdcbd79
  says: the dispatcher has the batch-claim selector 0x3bdcbd79
  for:
  - evidence-1
  - what
- id: sel-verifier
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 63be46f494
  says: the dispatcher has the signature verifier selector 0xbe46f494
  for:
  - notes
- id: pubkey-call
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 5b600554909150610c55906201000090046001600160a01b03168286611a4256
  says: the batch claim loads slot 5, shifts right 16 bits, masks the address and calls the verifier
  for:
  - evidence-1
  - what
- id: pubkey-call1
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 5f611e0a8888338c8a8a6108db565b600554909150611e2a906201000090046001600160a01b03168286611a4256
  says: the single claim builds the hash, loads slot 5, shifts right 16 bits, masks the address and calls the verifier
  for:
  - evidence-1
  - what
- id: claim-hash
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 5f610c358989338d8b8b5f81518110610c2857610c286135f7565b60200260200101516108db56
  says: the batch claim passes the caller and parameters to the hash builder 0x08db
  for:
  - what
- id: eip191
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 19457468657265756d205369676e6564204d6573736167653a0a3332
  says: the verifier hashes the signed value with the Ethereum signed message prefix
  for:
  - what
- id: ecrecover-inline
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 6001600160a01b038a169060019060a0016020604051602081039080840390855afa
  says: the verifier builds the ecrecover input and staticcalls the precompile at 0x01 with all gas
  for:
  - what
- id: signerr1
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 7369676e45727231
  says: the verifier carries the signErr1 error for a recovered signer mismatch
  for:
  - notes
- id: signerr2
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 39b4b3b722b93919
  says: the verifier carries the signErr2 error for its second recovery comparison
  for:
  - notes
- id: verr
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 2b32b922b93960d1
  says: the claim code carries the VerErr error for a failed verification
  for:
  - notes
- id: caller-gate
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 5b33803b8015610b4657
  says: the claim checks that the caller's code size is zero before continuing
  for:
  - justification
  - what
- id: contracts-error
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 10dbdb9d1c9858dd1cc8185c99481b9bdd08185b1b1bddd959
  says: the claim carries the Contracts are not allowed error for a caller with code
  for:
  - what
- id: slot5-write
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 6005805460ff81161560ff19909116179055
  says: the slot 5 write masks in only its lowest byte (0xff), leaving the address bits
  for:
  - action
  - justification
  - what
- id: claim-transfer
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 6001600160a01b038c16338c6124f8565b
  says: the single claim masks the token address and calls transfer with the caller and amount
  for:
  - evidence-1
  - what
- id: transfer-sel
  bytecode: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  has: 63a9059cbb
  says: the claim and withdraw paths call the token transfer selector
  for:
  - evidence-1
  - what
- id: no-1271
  selector: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature(bytes32,bytes) selector
  for:
  - justification
  - what
- id: no-1271-legacy
  selector: '0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature(bytes,bytes) selector
  for:
  - what
- id: eip8151
  ref: https://raw.githubusercontent.com/ethereum/EIPs/aa898f9d7fb96663cb153d90f97319749a0bffa0/EIPS/eip-8151.md
  says: EIP-8151 returns nothing from ecrecover for an account with real code and still recovers a 7702 delegation
  for:
  - action
  - justification
  - what
sources:
- study: ecrecover-caller-census
  who: census-01a28342
  date: 2026-12-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-873d92e3, the row's refuter
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-174, the reader who settled the row
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: MUMUNailMasterClaim 0x873d92e3: both claim paths recover the voucher signer with ECDSA/ecrecover
    and compare it with the public key stored in slot 5 (0x57f2969f..., an account with no code and nonce 0); a
    caller must have no code, no ERC-1271 selector is present, and no call goes to the signer. The only write touching
    slot 5 is owner-only (0x7e5b257f) and masks with 0xff, changing only its lowest byte, so the key cannot be replaced;
    there is no proxy or EIP-1967 slot. The contract is not paused and holds 1,657 MUNM; the slot-19 withdraw address
    can move them through withdrawFunds, so impact is liveness. INFORMATIONAL PQ-17 migration notice, unfixed third-party:
    claimers submit the key''s voucher and cannot make it vouch if its account takes real code; an EIP-7702 delegation
    keeps working. The team moves the MUNM out through withdrawFunds and deploys a replacement with a rotatable
    key. Refuter agreed, no objection; no corrections.'
- who: "reader-174"
  date: 2026-12-21
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both claim functions recover the voucher signer with ecrecover and compare it with the key in slot 5, which no function replaces; claimers submit the voucher and cannot make the key vouch if its account takes real code (third-party)."
  claims: "92283f71df963fbc3fd7ebbb6db62e776f55b879198bccb976285f1a2fc747d3"
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-31
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: both claims compare the recovered address with the key in slot 5, and no function writes that address; the owner can take the 1,657 MUNM out; others can't."
  claims: "492135b2828a194dbfadc772ba11c2baf37d120a90b22cf0595933ecab078bba"
related: []
---

## What happens

It pays MUNM to claimers who submit a voucher signed by its stored key, comparing the recovered signer with it; no function replaces it. If the key's account takes real code, claims fail: it cannot vouch in a claimer's transaction (a 7702 delegation works). It is not paused and holds 1,657 MUNM.

## Evidence

- [The contract](https://etherscan.io/address/0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df#code) is unverified; its claim functions recover the voucher's signer, compare it with the stored public key, and transfer MUNM to the caller.
- [At the block](https://etherscan.io/address/0x873d92e3c8f01b2b2dcad61a3f20f9e13bf327df) it is not paused, the stored key is set, and it holds 1,657 MUNM.
- [The key's account](https://etherscan.io/address/0x57f2969f27438bc1241837405fea7822d7851e76) has no code at the block and has never sent a transaction.

## Reviewer notes

### Mechanism

Unverified code, read from a decompiler. The runtime has two claim functions (0xe229e6cb, 0x3bdcbd79), publicKey() (0x63ffab31) and verifier 0xbe46f494. publicKey() reads slot 5 >> 16 masked to 160 bits = 0x57f2969f27438bc1241837405fea7822d7851e76. Both claim functions require not paused (slot 0 low byte 0) and caller code size 0 (EXTCODESIZE; 'Contracts are not allowed'), build an EIP-191 hash via 0x08db including CALLER, load the key from slot 5, call the verifier with (key, hash, signature), then transfer MUNM (slot 20) to CALLER. The verifier hashes arg1 with the EIP-191 prefix, calls ECDSA.recover, compares the recovered address with arg0 ('signErr1'), then repeats ecrecover inline ('signErr2'); it reverts on mismatch, returns true on match. No ERC-1271 selector and no call to the signer. The only storage write touching slot 5 is owner-only 0x7e5b257f, which masks with 0xff and toggles the low byte, leaving the key address bits; no proxy, EIP-1967 slots zero, so the key cannot be replaced. At block 26,438,999: paused() false, slot 1 = 1, key set, contract holds 1,657 MUNM. The withdraw address (slot 19) can call withdrawFunds (0xc1075329) to move all 1,657 MUNM to itself. Under amended EIP-8151, an account with real code makes ecrecover return nothing: both comparisons against the nonzero key fail and its code cannot run in a claimer's transaction; its account also fails the caller gate. Hence unfixed: third-party; the path is open at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A fixed gas amount: the ecrecover precompile is called with GAS in both recover helpers, so 5,900 gas cold would not stop it.
- Ruled out: An ERC-1271 path for a key with real code: neither isValidSignature selector is present.
- Ruled out: A function that replaces the key: the only write to slot 5 masks with 0xff and changes its lowest byte; the contract has no proxy and its EIP-1967 implementation, admin and beacon slots are zero.
- Ruled out: A path that accepts an empty ecrecover answer: the verifier compares the recovered address with the nonzero stored key; an invalid signature reverts with ECDSAInvalidSignature (0xf645eedf), and a mismatched valid signer reverts signErr1.
- Ruled out: A claim without the key's signature: both claim functions call the verifier and revert on failure; a dummy claim call reaches signature recovery and reverts.
- Ruled out: A closed path at the block: paused() is false, the reentrancy lock is free, the key is set, and the contract holds 1,657 MUNM.
- Ruled out: Permanent lock of the tokens: the withdraw address can move all 1,657 MUNM out through withdrawFunds (eth_call succeeds).
- Ruled out: A proxy or delegation in front of this address: its code is the contract itself (EIP-1967 slots zero).

### History

- 2026-12-19: reported by study ecrecover-caller-census.
- 2026-12-21: reviewed again and rewritten from checks that were re-run.

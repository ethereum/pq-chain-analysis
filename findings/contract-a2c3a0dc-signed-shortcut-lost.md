---
id: contract-a2c3a0dc-signed-shortcut-lost
format: 2
title: GATE token's signed permit and transfer stop for holders with real code
status: candidate
severity: INFORMATIONAL
justification: A holder loses permit by moving its account to real code; approve still does the same act.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xa2c3a0dc05bfa9bc957732590143252d45df30e2'
  code: bytecode
  code_url: https://etherscan.io/address/0xa2c3a0dc05bfa9bc957732590143252d45df30e2#code
  proxy_of: '0xf1deccdf6077ea6ec6818acce548b9bd2050cba9'
  copies: 2
  family: 71924c24a746c1d64c5f02372ed76d48
  upgradeable: 'yes'
  admin: '0x7d682d7228a2c1949875209a01f3f0da14d152a5'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 3
impact: liveness
action: Upgrade permit and the signed transfer to ask ERC-1271, or tell holders to use approve and transfer.
evidence_level: executed
checks:
- id: permit-ok
  call: '0xa2c3a0dc05bfa9bc957732590143252d45df30e2'
  data: '0xd505accf00000000000000000000000080f8f897e8885b8a4385ed313aa7917c00b5f691000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cfe24d9f335c403d6f21c4cf8d35aed9eb11e6eaf488eb9abe1136283ca33636212776920fc072de71de6b623d62a153734f18f029c69500e3b4b97c55c689010'
  is: 0x
  says: a permit signed with ECDSA by test account 0x80f8f897 for its own tokens succeeds at the block
  for:
  - evidence-1
  - justification
  - what
- id: permit-1271
  call: '0xa2c3a0dc05bfa9bc957732590143252d45df30e2'
  data: '0xd505accf000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000f4865700000000000000000000000000000000000000000000000000000000000000001cfe24d9f335c403d6f21c4cf8d35aed9eb11e6eaf488eb9abe1136283ca33636212776920fc072de71de6b623d62a153734f18f029c69500e3b4b97c55c689010'
  override:
    '0x000000000000000000000000000000000000dead':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'ERC20Permit: invalid signature'
  says: with an owner whose code answers ERC-1271 with the magic value, permit still requires the ECDSA signer to
    be the owner and reverts
  for:
  - evidence-1
  - justification
  - what
- id: approve-ok
  call: '0xa2c3a0dc05bfa9bc957732590143252d45df30e2'
  fn: approve(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 1
  from: '0x80F8F897E8885b8A4385ED313aa7917c00b5F691'
  is: true
  says: a holder can approve a spender by a direct call
  for:
  - action
  - justification
  - what
- id: sel-permit
  selector: '0xf1deccdf6077ea6ec6818acce548b9bd2050cba9'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has EIP-2612 permit
  for:
  - evidence-2
- id: sel-approve
  selector: '0xf1deccdf6077ea6ec6818acce548b9bd2050cba9'
  fn: approve(address,uint256)
  says: the implementation has approve
  for:
  - evidence-2
- id: no-1271
  selector: '0xf1deccdf6077ea6ec6818acce548b9bd2050cba9'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the implementation never calls ERC-1271 isValidSignature
  for:
  - evidence-2
  - what
- id: admin-slot
  storage: '0xa2c3a0dc05bfa9bc957732590143252d45df30e2'
  slot: '0xb53127684a568b3173ae13b9f8a6016e243e63b6e8ee1178d6a717850b5d6103'
  is: '0x7d682d7228a2c1949875209a01f3f0da14d152a5'
  says: the EIP-1967 admin of the proxy is 0x7d682d72
  for:
  - action
  - evidence-3
- id: admin-owner
  call: '0x7d682d7228a2c1949875209a01f3f0da14d152a5'
  fn: owner()(address)
  is: '0x4a8bd45a33883d2d157d8d0ac07aac7cf18bfb16'
  says: the proxy admin is owned by the Safe 0x4a8bd45a
  for:
  - action
  - evidence-3
- id: admin-upgrade
  call: '0x7d682d7228a2c1949875209a01f3f0da14d152a5'
  fn: getProxyImplementation(address)(address)
  args:
  - '0xa2c3a0dc05bfa9bc957732590143252d45df30e2'
  is: '0xf1deccdf6077ea6ec6818acce548b9bd2050cba9'
  says: the proxy admin manages this proxy and reads its implementation, as a ProxyAdmin that can upgrade it
  for:
  - action
  - evidence-3
- id: safe-threshold
  call: '0x4a8bd45a33883d2d157d8d0ac07aac7cf18bfb16'
  fn: getThreshold()(uint256)
  is: 3
  says: the Safe needs 3 signatures
  for:
  - evidence-3
- id: safe-owners
  call: '0x4a8bd45a33883d2d157d8d0ac07aac7cf18bfb16'
  fn: getOwners()(address[])
  is:
  - '0x9015dc600a83cc8c9c7DD4f57bc047afD20AED2c'
  - '0x14752e5A568Ec5E8c109180C1AeF4cC3B0367283'
  - '0x7B17116c5C56264a70B956FEC54E3a3736e08Af0'
  - '0xEfa1c8C9409eFC3C46b3625e998860439998557D'
  - '0x330E7b7F5Af6A0D3778A8354e80B8C23976dA935'
  says: the Safe has 5 owners
  for:
  - evidence-3
- id: self-balance
  call: '0xa2c3a0dc05bfa9bc957732590143252d45df30e2'
  fn: balanceOf(address)(uint256)
  args:
  - '0xa2c3a0dc05bfa9bc957732590143252d45df30e2'
  is: 0
  says: the token holds none of its own tokens
  for:
  - notes
- id: eth-balance
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xa2c3a0dc05bfa9bc957732590143252d45df30e2'
  is: 0
  says: the token holds no ETH
  for:
  - notes
- id: sel-signed-transfer
  selector: '0xf1deccdf6077ea6ec6818acce548b9bd2050cba9'
  fn: transfer(address,address,uint256,uint256,uint256,bytes)
  says: the implementation has a signed transfer
  for:
  - notes
- id: signed-transfer-ok
  call: '0xa2c3a0dc05bfa9bc957732590143252d45df30e2'
  data: '0x0982d5b0000000000000000000000000e239cdc5fbe977a8a141b72194d3cf8c41bc5bc6000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000c0000000000000000000000000000000000000000000000000000000000000004199c9e5ab0857ba24b0c2b7133354da014cefa50a09e33c143426c8463b6bd54e63fc6899dceecda14ffec1fecbecbf9eb3f715e2d4be275874052d39df32aa991c00000000000000000000000000000000000000000000000000000000000000'
  is: '0x0000000000000000000000000000000000000000000000000000000000000001'
  says: a transfer signed with ECDSA by test holder 0xe239cdc5 for its own tokens succeeds at the block when anyone
    relays it
  for:
  - what
- id: signed-transfer-1271
  call: '0xa2c3a0dc05bfa9bc957732590143252d45df30e2'
  data: '0x0982d5b0000000000000000000000000000000000000000000000000000000000000dead000000000000000000000000000000000000000000000000000000000000dead00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000700000000000000000000000000000000000000000000000000000000000000c00000000000000000000000000000000000000000000000000000000000000041ab04b6e7e502f233264004a8de725d2073fa1e8e30654ca002c4de97a89a7d40342e4e7de0bffec6d699fdf5635ca4a62a10c2ac9559eed5a552483044882cbc1b00000000000000000000000000000000000000000000000000000000000000'
  override:
    '0x000000000000000000000000000000000000dead':
      code: '0x631626ba7e60e01b60005260206000f3'
  reverts_with: 'Validate: invalid signature'
  says: with a from whose code answers ERC-1271, the signed transfer still requires the ECDSA signer to be from
    and reverts
  for:
  - what
- id: sel-mint-by-sig
  selector: '0xf1deccdf6077ea6ec6818acce548b9bd2050cba9'
  fn: mintAllRewardBySig(uint256,uint256,uint256,uint8,bytes32,bytes32)
  says: the implementation has a signed reward claim
  for:
  - notes
- id: sel-mint-direct
  selector: '0xf1deccdf6077ea6ec6818acce548b9bd2050cba9'
  fn: mintAllReward()
  says: the implementation has the direct reward claim
  for:
  - notes
- id: mint-by-sig-ecdsa
  call: '0xa2c3a0dc05bfa9bc957732590143252d45df30e2'
  data: '0x5382fe980000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000002540be3ff000000000000000000000000000000000000000000000000000000000000001b11111111111111111111111111111111111111111111111111111111111111112222222222222222222222222222222222222222222222222222222222222222'
  reverts_with: 'ECDSA: invalid signature'
  says: the signed reward claim is open to any caller and goes straight to ECDSA recovery
  for:
  - notes
- id: transfer-direct
  call: '0xa2c3a0dc05bfa9bc957732590143252d45df30e2'
  fn: transfer(address,uint256)(bool)
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - 0
  from: '0xe239cdc5fbe977a8a141B72194D3CF8c41bC5BC6'
  is: true
  says: a holder can transfer by a direct call
  for:
  - action
  - what
- id: claim-allowance
  call: '0xa2c3a0dc05bfa9bc957732590143252d45df30e2'
  fn: mintAllReward()
  from: '0xe239cdc5fbe977a8a141B72194D3CF8c41bC5BC6'
  reverts_with: 'ERC20Mintable: Minting allowance need to be greater than 0'
  says: a reward claim first needs a minting allowance, which this holder lacks
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-a2c3a0dc, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: refuted
  note: 'disagree: what-1/title: the token also has a holder-signed transfer transfer(from,to,amount,fee,nonce,sig)
    and mintAllRewardBySig, both ECDSA-only; the card should name all three signed shortcuts, not permit alone;
    action: upgrading permit alone leaves the signed transfer and signed reward claim broken; the action should
    cover all three (or point holders to approve, transfer and mintAllReward) (the card was edited after this answer)'
- who: reader-94, the reader who settled the row (also its author)
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: GATE token proxy (unverified implementation, judged from bytecode and test calls): permit and a signed
    transfer take only ECDSA, no ERC-1271; a holder whose account takes real code loses both and keeps approve and
    transfer. INFORMATIONAL PQ-19 candidate; both live. The refuter showed the card named permit alone; verify_card
    then showed the signed reward claim is gated by a minting allowance no check reads, so the card is scoped to
    the two proven paths and the reward claim is an open question.'
- who: "reader-94"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and signed transfer succeed by ECDSA at the block and revert for a 1271-answering holder (permit-ok, permit-1271, signed-transfer-*); direct approve/transfer succeed"
  claims: "a22168b158ade8c67254e046eb96bf83b93168bc580c9d24e42fcaaad4988156"
related: []
---

## What happens

This GATE token takes ECDSA signatures for permit and for a signed transfer, and never asks a holder's account through ERC-1271. Both are live at the block. A holder whose account takes real code loses them and keeps approve and transfer.

## Evidence

- [The token](https://etherscan.io/address/0xa2c3a0dc05bfa9bc957732590143252d45df30e2#code) accepts a test permit its holder signed with ECDSA and refuses one for an account whose code answers ERC-1271.
- [Its code](https://etherscan.io/address/0xf1deccdf6077ea6ec6818acce548b9bd2050cba9#code) has permit and approve and no ERC-1271 call.
- [The proxy admin](https://etherscan.io/address/0x7d682d7228a2c1949875209a01f3f0da14d152a5) can upgrade the token; a Safe needing 3 of 5 owners owns it.

## Reviewer notes

### Mechanism

The address is an EIP-1967 transparent proxy whose unverified implementation 0xf1deccdf is an ERC-20 named Gate (GATE) with OpenZeppelin-style ERC20Permit: its code holds the strings 'ERC20Permit: expired deadline', 'ERC20Permit: invalid signature' and the OpenZeppelin ECDSA errors, and no ERC-1271 selector. A permit for 1 GATE-wei signed with a test key for its own address succeeds in an eth_call at the block; the same signature with the owner set to an address whose overridden code answers isValidSignature with the magic value reverts with 'ERC20Permit: invalid signature', so the owner is compared with the ECDSA-recovered address and never asked. approve(address,uint256) from the same account returns true. Every STATICCALL in the implementation forwards GAS, so no fixed gas reaches the precompile. The proxy admin 0x7d682d72 (ProxyAdmin, upgrade selector present) is owned by a Safe 1.3.0 with threshold 3 of 5 owners.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: a fixed gas amount: every STATICCALL in the implementation takes its gas from GAS; the dossier lists no replays.
- Ruled out: an ERC-1271 path: neither 0x1626ba7e nor the legacy 0x20c13b0b appears in the implementation, and the override test shows a 1271-answering owner refused.
- Ruled out: a closed path: the test permit succeeds at the block.
- Ruled out: holdings: GATE balanceOf(self) and the ETH balance are 0; Etherscan lists no token, NFT or 1155 transfers to it. The card makes no claim about holdings.

### Questions

- The signed reward claim mintAllRewardBySig is ECDSA-only too, but any claim, signed or direct, first needs a minting allowance; whether anyone holds one, and who grants it, was not read, so its state is not settled.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

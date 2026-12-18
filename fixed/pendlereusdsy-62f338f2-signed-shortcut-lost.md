---
id: pendlereusdsy-62f338f2-signed-shortcut-lost
format: 2
title: SY-reUSD permit stops for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve stays open to it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x62f338f22045cdac5dcc6b7b0bcaa21cf1c7b2d4'
  name: PendleREUSDSY
  project: pendle
  code: verified
  code_url: https://etherscan.io/address/0xd99a70d5caff9cb3c0aa093e2c50802233616435#code
  proxy_of: '0xd99a70d5caff9cb3c0aa093e2c50802233616435'
  copies: 6
  family: f107edbbae382f0d88254263544dc550
  upgradeable: 'yes'
  admin: '0xae7e6567664e3a89340a41cc3a87f478fca1ae2c'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 37
impact: liveness
action: Tell holders whose accounts take real code to call approve directly; permit stops for them, an EIP-7702
  delegation keeps it.
evidence_level: source
checks:
- id: proxy-impl
  storage: '0x62f338f22045cdac5dcc6b7b0bcaa21cf1c7b2d4'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x000000000000000000000000d99a70d5caff9cb3c0aa093e2c50802233616435'
  says: the proxy runs the PendleREUSDSY implementation 0xd99a70d5
  for:
  - evidence-1
- id: permit-recover
  source: '0xd99a70d5caff9cb3c0aa093e2c50802233616435'
  file: flattened/PendleREUSDSY_flattened.sol
  lines:
  - 4907
  - 4908
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA and requires it to equal the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-approve
  source: '0xd99a70d5caff9cb3c0aa093e2c50802233616435'
  file: flattened/PendleREUSDSY_flattened.sol
  line: 4910
  has: _approve(owner, spender, value);
  says: a valid permit sets the owner's allowance for the spender
  for:
  - evidence-1
  - what
- id: ecrecover
  source: '0xd99a70d5caff9cb3c0aa093e2c50802233616435'
  file: flattened/PendleREUSDSY_flattened.sol
  line: 3737
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover precompile; a zero result is an error that reverts
  for:
  - action
  - justification
  - what
- id: approve-direct
  source: '0xd99a70d5caff9cb3c0aa093e2c50802233616435'
  file: flattened/PendleREUSDSY_flattened.sol
  lines:
  - 4169
  - 4173
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deposit-mint
  source: '0xd99a70d5caff9cb3c0aa093e2c50802233616435'
  file: flattened/PendleREUSDSY_flattened.sol
  lines:
  - 4984
  - 4989
  has: _mint(receiver, amountSharesOut);
  says: deposits take the depositor's tokens and mint shares to the receiver
  for:
  - what
  - whose
- id: pause-gate
  source: '0xd99a70d5caff9cb3c0aa093e2c50802233616435'
  file: flattened/PendleREUSDSY_flattened.sol
  line: 5107
  has: internal virtual override whenNotPaused {}
  says: the pause gates only token movements, not approve
  for:
  - notes
- id: name
  call: '0x62f338f22045cdac5dcc6b7b0bcaa21cf1c7b2d4'
  fn: name()(string)
  is: SY reUSD
  says: the token's name at the block
  for:
  - what
- id: yield-token
  call: '0x62f338f22045cdac5dcc6b7b0bcaa21cf1c7b2d4'
  fn: yieldToken()(address)
  is: '0x5086bf358635B81D8C47C66d1C8b9E567Db70c72'
  says: the token's yield token is reUSD
  for:
  - what
- id: supply
  call: '0x62f338f22045cdac5dcc6b7b0bcaa21cf1c7b2d4'
  fn: totalSupply()(uint256)
  is: '11763015658285241773099'
  says: the shares outstanding at the block
  for:
  - whose
- id: backing
  call: '0x5086bf358635b81d8c47c66d1c8b9e567db70c72'
  fn: balanceOf(address)(uint256)
  args:
  - '0x62f338f22045cdac5dcc6b7b0bcaa21cf1c7b2d4'
  is: '11763015658285241773099'
  says: 'the reUSD held equals the shares outstanding: it backs the holders'' shares'
  for:
  - whose
- id: not-paused
  call: '0x62f338f22045cdac5dcc6b7b0bcaa21cf1c7b2d4'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
- id: no-1271
  bytecode: '0xd99a70d5caff9cb3c0aa093e2c50802233616435'
  has: 1626ba7e
  absent: true
  says: the implementation's runtime code has no ERC-1271 selector
  for:
  - evidence-1
- id: no-1271-legacy
  bytecode: '0xd99a70d5caff9cb3c0aa093e2c50802233616435'
  has: 20c13b0b
  absent: true
  says: the implementation's runtime code has no legacy ERC-1271 selector
  for:
  - evidence-1
- id: permit-sel
  selector: '0xd99a70d5caff9cb3c0aa093e2c50802233616435'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: permit is in the deployed implementation code
  for:
  - notes
- id: team
  source: '0xd99a70d5caff9cb3c0aa093e2c50802233616435'
  file: flattened/PendleREUSDSY_flattened.sol
  line: 4037
  has: Pendle's ERC20 implementation
  says: 'the verified source names the team: Pendle''s ERC20 implementation'
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-62f338f2, the row's refuter
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-2, the reader who settled the row
  date: 2026-12-06
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Pendle SY reUSD proxy: permit ECDSA only beside approve (pause gates transfers only); 11,763
    shares backed one for one by reUSD. LOW -> INFORMATIONAL PQ-19, liveness, whose users. Refuter agreed.'
- who: "casparschwa:T-01a25d1e-2c9d-705d-8462-ead6b05f0a08, claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: every check re-runs ok on the node; team pendle rests on `team`: flattened/PendleREUSDSY_flattened.sol lines 4037-4037: * @dev Pendle's ERC20 implementation, modified from @openzeppelin implementation"
  claims: "237678f596fb0fc46f4ae9790874f8853a5db6a746245f5337b6f7ace22e1067"
related: []
---

## What happens

This Pendle token wraps reUSD and lets a holder approve a spender with an ECDSA-signed permit or by calling approve itself. A holder whose account takes real code can no longer use permit; approve still works, and an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xd99a70d5caff9cb3c0aa093e2c50802233616435#code) requires the ECDSA-recovered signer to equal the owner; approve sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The address is an EIP-1967 proxy whose implementation is PendleREUSDSY (0xd99a70d5). permit (PendleERC20PermitUpg, flattened lines 4892-4911) hashes the EIP-712 Permit struct with the owner's nonce, recovers the signer with OpenZeppelin ECDSA.recover (ecrecover at line 3737; a zero result is an error and recover reverts) and requires it to equal the owner named in the call (line 4908), then calls _approve(owner, spender, value). Under EIP-8151 the recovery returns nothing for an owner whose account has real code, so permit reverts for that owner; an EIP-7702 delegation still recovers. approve (PendleERC20Upg, lines 4169-4173) sets the allowance of msg.sender with no signature, so the same act stays open by a direct call. The token is SY reUSD: deposit (SYBaseUpg, lines 4975-4991) takes the depositor's reUSD and mints shares 1:1 to the receiver; at the block 11,763.02 shares are outstanding and the proxy holds exactly as much reUSD.

### Checks

- Header facts: this address alone, at block 26,438,999; 6 addresses run this code.
- Ruled out: an ERC-1271 path for an owner with code: permit calls only ECDSA.recover, and neither ERC-1271 selector (0x1626ba7e, 0x20c13b0b) is in the implementation's runtime code.
- Ruled out: a fixed gas amount on the recovery: Solidity's ecrecover forwards all gas.
- Ruled out: a pause that closes permit or approve: the pause sits in _beforeTokenTransfer (line 5107), which approve and permit do not call, and paused() is false at the block.
- Ruled out: a signature another party relies on: a permit only sets an allowance, and the holder can void an outstanding one by approving again or moving its balance.
- Ruled out: other addresses running this implementation code (the study counts 6): plain copies, left to the copy rows; this card is this proxy's own.
- Ruled out: consistency with the filed SY cards (SY-weETH, SY-sUSDe, SY-stETH): same Pendle permit code and the same reading.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-06: reviewed again and rewritten from checks that were re-run.

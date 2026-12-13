---
id: contract-605fdd53-signed-shortcut-lost
format: 2
title: Frostkin token holders whose accounts take real code lose permit
status: candidate
severity: INFORMATIONAL
justification: A holder who moves its account to real code loses only permit; it can still call approve itself.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x605fdd53694e58a657d1e217b69e4fa232a487aa'
  code: bytecode
  code_url: https://etherscan.io/address/0x605fdd53694e58a657d1e217b69e4fa232a487aa#code
  copies: 18
  family: 0aa5b724ec2f932ad7758d22f8d6778a
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 7
impact: liveness
action: Tell holders to approve spenders by calling approve, not by permit, once their accounts take real code.
evidence_level: bytecode
checks:
- id: code
  code: '0x605fdd53694e58a657d1e217b69e4fa232a487aa'
  is: contract
  bytes: 2231
  says: the address runs 2,231 bytes of contract code
  for:
  - evidence-3
- id: recover
  bytecode: '0x605fdd53694e58a657d1e217b69e4fa232a487aa'
  has: 60208060805f60015afa93853d5103610274
  says: permit calls the precompile at address 1 with all remaining gas and jumps to the revert when the recovered
    address differs from the holder
  for:
  - evidence-1
  - justification
  - what
- id: invalid
  bytecode: '0x605fdd53694e58a657d1e217b69e4fa232a487aa'
  has: 5b63ddafbaef
  says: the jump target reverts with InvalidPermit()
  for:
  - evidence-1
  - justification
  - what
- id: permit-sel
  selector: '0x605fdd53694e58a657d1e217b69e4fa232a487aa'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has permit
  for:
  - evidence-1
  - what
- id: approve-sel
  selector: '0x605fdd53694e58a657d1e217b69e4fa232a487aa'
  fn: approve(address,uint256)
  says: the code has approve
  for:
  - action
  - evidence-2
  - what
- id: approve
  bytecode: '0x605fdd53694e58a657d1e217b69e4fa232a487aa'
  has: 637f5e9f20600c52335f52806034600c2055
  says: approve stores the allowance in the slot keyed by the caller, with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-owner
  selector: '0x605fdd53694e58a657d1e217b69e4fa232a487aa'
  fn: owner()
  absent: true
  says: the code has no owner function
  for:
  - evidence-3
- id: no-upgrade
  selector: '0x605fdd53694e58a657d1e217b69e4fa232a487aa'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - evidence-3
- id: no-proxy
  storage: '0x605fdd53694e58a657d1e217b69e4fa232a487aa'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: the EIP-1967 implementation slot is empty
  for:
  - evidence-3
- id: name
  call: '0x605fdd53694e58a657d1e217b69e4fa232a487aa'
  fn: symbol()(string)
  args: []
  is: FKN
  says: the token's symbol is FKN
  for:
  - what
- id: supply
  call: '0x605fdd53694e58a657d1e217b69e4fa232a487aa'
  fn: totalSupply()(uint256)
  args: []
  is: '1000000000000000000000000000'
  says: the token has a supply of one billion FKN
  for:
  - whose
- id: trade
  logs: '0x605fdd53694e58a657d1e217b69e4fa232a487aa'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26148948
  to: 26148948
  topics:
  - '0x000000000000000000000000000000000004444c5dc75cb358380d2e3de08a90'
  min: 1
  says: FKN moved from the Uniswap v4 PoolManager to a holder at block 26,148,948
  for:
  - evidence-3
  - whose
- id: tname
  call: '0x605fdd53694e58a657d1e217b69e4fa232a487aa'
  fn: name()(string)
  args: []
  is: Frostkin
  says: the token's name is Frostkin
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-605fdd53, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-58, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Frostkin (FKN) token, unverified: permit ECDSA only, approve direct, no owner/pause/upgrade (live).
    PQ-19 INFORMATIONAL candidate. 17 other copies not reviewed here. Refuter agreed.'
- who: "reader-58"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Bytecode checks show permit requires ecrecover to return the holder, no 1271; approve direct; no owner, pause or upgrade, so the path is live as the card states. Candidate on bytecode; PQ-19 INFORMATIONAL fits."
  claims: "a60a4776666cded5dfb59b2139b8985fe83edd144bf927704c0d681b68508c53"
related: []
---

## What happens

The Frostkin (FKN) token lets a holder approve a spender by calling approve or by an ECDSA-signed permit. Permit accepts only a signature that recovers to the holder, so it stops working once the holder's account takes real code; an EIP-7702 delegation keeps it, and approve still works.

## Evidence

- [permit](https://etherscan.io/address/0x605fdd53694e58a657d1e217b69e4fa232a487aa#code) calls the ecrecover precompile with all remaining gas and reverts unless it returns the holder.
- [approve](https://etherscan.io/address/0x605fdd53694e58a657d1e217b69e4fa232a487aa#code) sets the caller's own allowance for a spender with no signature.
- [FKN moved through Uniswap](https://etherscan.io/tx/0xfdb1e543c45d9aa1597326a7ccc36148aab79c174d46b6e3fdbfa702a5b8f001) at block 26,148,948; the code has no owner or upgrade function, so permit stays live.

## Reviewer notes

### Mechanism

Unverified bytecode (2,231 bytes) of a Solady-style ERC20 with permit. permit (0xd505accf) checks the deadline, builds the EIP-712 digest with the holder's nonce, and calls the ecrecover precompile (address 1) by STATICCALL with GAS, then compares the returned address with the holder argument and reverts with InvalidPermit (0xddafbaef) when they differ (bytes at 0x224-0x236 and the revert at 0x274). On success it bumps the nonce and stores the allowance. approve (0x095ea7b3, bytes from 0x669) stores the allowance under keccak(spender, 0x7f5e9f20, CALLER) with no signature. The runtime has one STATICCALL and no other CALL, no ERC-1271 path and no code-size branch. The dispatcher has 12 selectors (name, approve, totalSupply, transferFrom, decimals, DOMAIN_SEPARATOR, balanceOf, nonces, symbol, transfer, permit, allowance): no owner, mint, pause or upgrade. Permit2 (0x...22d473030f116ddee9f6b43ac78ba3) has a fixed infinite allowance. Supply is 1e27 FKN.

### Checks

- Header facts: this address alone, at block 26,438,999; 18 addresses run this code.
- Ruled out: an ERC-1271 or code-size path for holders with code: the runtime has a single STATICCALL (to the precompile) and no other call or EXTCODESIZE.
- Ruled out: a fixed gas amount: the precompile call forwards GAS, so EIP-8151's higher recovery price breaks nothing by itself; the dossier lists no replays.
- Ruled out: a pause, owner or upgrade that could close or change permit: none of those selectors is in the dispatcher, and the EIP-1967 slot is empty.
- Ruled out: an idle copy: the address emitted a Transfer from the Uniswap v4 PoolManager at block 26,148,948, within the 90 days to the block; its 17 other copies are not reviewed here.
- Ruled out: the family's verified name MemetricToken belongs to another copy; this address is unverified, so no contract name is stated (its ERC20 name() returns Frostkin).

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

---
id: aloepoolcapped-325441fd-signed-shortcut-lost
format: 2
title: Aloe V1 vault shares lose permit for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its account to real code loses permit, and approve still does the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x325441fdb3bd45a8093994303cf9b67f3689ac11'
  name: AloePoolCapped
  code: verified
  code_url: https://etherscan.io/address/0x325441fdb3bd45a8093994303cf9b67f3689ac11#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell share holders that approve keeps working after their accounts take real code, while permit stops.
evidence_level: source
checks:
- id: permit
  source: '0x325441fdb3bd45a8093994303cf9b67f3689ac11'
  file: '@openzeppelin/contracts/token/ERC20/extensions/draft-ERC20Permit.sol'
  lines:
  - 57
  - 60
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: permit recovers the signer with ECDSA, requires it to equal the owner named in the call, then sets the allowance
  for:
  - action
  - evidence-1
  - justification
  - what
- id: recover
  source: '0x325441fdb3bd45a8093994303cf9b67f3689ac11'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 79
  has: address signer = ecrecover(hash, v, r, s);
  says: the recovery is the ecrecover builtin, with no fixed gas amount
  for:
  - notes
- id: approve
  source: '0x325441fdb3bd45a8093994303cf9b67f3689ac11'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  lines:
  - 130
  - 131
  has: _approve(_msgSender(), spender, amount);
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: name
  source: '0x325441fdb3bd45a8093994303cf9b67f3689ac11'
  file: contracts/AloePoolERC20.sol
  line: 7
  has: constructor() ERC20Permit("Aloe V1") ERC20("Aloe V1", "ALOE-V1") {}
  says: the share token is named Aloe V1 and includes permit
  for:
  - what
- id: approve-sel
  selector: '0x325441fdb3bd45a8093994303cf9b67f3689ac11'
  fn: approve(address,uint256)
  says: the deployed code exposes approve
  for:
  - evidence-2
- id: permit-sel
  selector: '0x325441fdb3bd45a8093994303cf9b67f3689ac11'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code exposes permit
  for:
  - notes
- id: no-1271
  selector: '0x325441fdb3bd45a8093994303cf9b67f3689ac11'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 path for a holder with code
  for:
  - what
- id: no-upgrade
  selector: '0x325441fdb3bd45a8093994303cf9b67f3689ac11'
  fn: upgradeTo(address)
  absent: true
  says: the code has no upgrade function
  for:
  - notes
- id: supply
  call: '0x325441fdb3bd45a8093994303cf9b67f3689ac11'
  fn: totalSupply()(uint256)
  is: 0
  says: no vault shares are outstanding at the block, so no holder can use permit yet
  for:
  - what
- id: cap
  call: '0x325441fdb3bd45a8093994303cf9b67f3689ac11'
  fn: maxTotalSupply()(uint256)
  is: 100000000000000000000
  says: the deposit cap is 1e20 share units, above the zero supply
  for:
  - what
- id: cap-src
  source: '0x325441fdb3bd45a8093994303cf9b67f3689ac11'
  file: contracts/AloePoolCapped.sol
  line: 35
  has: 'require(totalSupply() <= maxTotalSupply, "Aloe: Pool already full");'
  says: deposit reverts only when the supply exceeds the cap
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-325441fd, the row's refuter
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-105, the reader who settled the row
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: Re-rated from LOW to INFORMATIONAL PQ-19: holders whose accounts take real code lose permit,
    which accepts only an ECDSA signature from the named owner with no ERC-1271 path, while a direct approve stays
    open. AloePoolCapped (verified); no shares at the block and the cap does not block deposits, so dormant, whose
    empty. Refuter agreed; card check ran on the final text.'
- who: "reader-105"
  date: 2026-12-15
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: OZ draft-ERC20Permit lines 57-58 require the ECDSA signer to equal owner, approve direct; totalSupply 0 with an open cap, as stated"
  claims: "81f2e15c0fd5ed1e2e920cfbdcd14c780aaa6dbf1a664aa4a8b34487aea9732a"
related: []
---

## What happens

This Aloe V1 vault's share token lets a holder set an allowance by an ECDSA-signed permit or by calling approve. A holder whose account takes real code loses permit; approve keeps working, and so does permit under an EIP-7702 delegation. At the block no shares exist; the deposit cap is not hit.

## Evidence

- [permit](https://etherscan.io/address/0x325441fdb3bd45a8093994303cf9b67f3689ac11#code) recovers the signer with ECDSA and requires it to equal the owner named in the call.
- [approve](https://etherscan.io/address/0x325441fdb3bd45a8093994303cf9b67f3689ac11#code) sets the caller's own allowance with no signature.

## Reviewer notes

### Mechanism

The vault (AloePoolCapped over AloePool over AloePoolERC20) is an ERC-20 share token built on OpenZeppelin ERC20Permit with domain name 'Aloe V1'. permit (draft-ERC20Permit.sol lines 40-61) hashes the EIP-2612 struct with the owner's nonce, recovers the signer with ECDSA.recover (ECDSA.sol line 79, the ecrecover builtin, which forwards all gas) and requires signer == owner before _approve(owner, spender, value). approve (ERC20.sol lines 130-131) does the same _approve for msg.sender. So a holder whose account takes real code gets the zero address back from recovery and permit reverts; approve, transfer, deposit and withdraw take no signature and keep working. No ERC-1271 path exists. Nothing else in the vault recovers a signature. Deposits mint shares to msg.sender (AloePool.sol line 154) and withdraw pays msg.sender for its own shares (lines 209-241). At the block totalSupply is 0 and maxTotalSupply is 1e20, so the vault has no share holders but deposits are not capped; anyone who deposits becomes a holder who can use permit or approve.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: isValidSignature(bytes32,bytes) selector 0x1626ba7e is absent from the runtime code.
- Ruled out: a gas amount fixed in code: the recovery is the Solidity ecrecover builtin, which passes all remaining gas (GAS before each STATICCALL in the runtime code); the dossier lists no replays.
- Ruled out: wrong code: keccak256 of the runtime code from the explorer equals the tool's code hash 0xd5fca614826bc68dbb102329f5d695c33812bdbd926b53c8925637a38c928767; no copies, no proxy, no upgrade function (upgradeTo selector absent).
- Ruled out: a signature checked again later by another party: permit is checked in the same call that uses it, so this is not a rated issue.
- Ruled out: sweep and setMaxTotalSupply are MULTISIG-only (AloePoolCapped.sol lines 41-60) and take no signature; they are not on the card.
- Ruled out: a closed path: totalSupply is 0 but the cap (1e20) does not block deposit, so new holders can appear; the card states the dormancy.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-15: reviewed again and rewritten from checks that were re-run.

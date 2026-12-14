---
id: sthusd-f7af0a80-signed-shortcut-lost
format: 2
title: sThUSD holders whose accounts take real code lose the permit shortcut
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to real code, and approve still works for it.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f'
  name: sThUSD
  project: tharwa-finance
  code: verified
  code_url: https://etherscan.io/address/0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  whose: users
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit fails once their account takes real code, and approve from that account still works.
evidence_level: source
checks:
- id: permit-recover
  source: '0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f'
  file: ERC20Permit.sol
  line: 59
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signature's signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-owner
  source: '0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f'
  file: ERC20Permit.sol
  lines:
  - 60
  - 62
  has: if (signer != owner) {
  says: permit requires the recovered signer to equal the holder and otherwise reverts
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: approve
  source: '0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f'
  file: ERC20.sol
  lines:
  - 120
  - 124
  has: address owner = _msgSender();
  says: approve sets the caller's own allowance from the caller alone, without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: supply
  call: '0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f'
  fn: totalSupply()(uint256)
  is: 56405222470327554021463
  says: 56,405.22 sThUSD of shares are outstanding at the block
  for:
  - evidence-3
  - whose
- id: held-thusd
  call: '0x76972f054ab43829064d31ff5f3acc5fabe57fe8'
  fn: balanceOf(address)(uint256)
  args:
  - '0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f'
  is: 88981862457764022988836
  says: the vault holds 88,981.86 thUSD at the block
  for:
  - evidence-3
  - whose
- id: asset-addr
  call: '0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f'
  fn: asset()(address)
  is: '0x76972F054aB43829064d31fF5f3AcC5Fabe57FE8'
  says: the vault's underlying asset is the mainnet thUSD token
  for:
  - whose
- id: not-paused
  call: '0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f'
  fn: paused()(bool)
  is: 'false'
  says: the vault is not paused at the block
  for:
  - notes
- id: cooldown-off
  call: '0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f'
  fn: cooldownPeriod()(uint256)
  is: 0
  says: the cooldown is off at the block, so the standard withdraw and redeem paths are on
  for:
  - notes
- id: transfers
  logs: '0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25790999
  to: 26438999
  count: 14
  says: 14 transfers of the shares were logged in the 90 days to the block, the last in block 26,278,800
  for:
  - evidence-3
- id: team-source
  source: '0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f'
  file: sThUSD.sol
  line: 10
  has: tharwa.finance
  says: the contract's verified source names the team's site, tharwa.finance
  for:
  - project
- id: team-ref
  ref: https://github.com/tharwa-finance/contracts-v0/blob/5bcea57e2c9a58ebca6f35b09d6a6eabecd02273/README.md
  says: the team's repository at a pinned commit names this address its mainnet sThUSD
  for:
  - project
- id: stray-code
  code: '0x3f34758001e8850c0c350f2d19fdc9fd3e80e959'
  is: contract
  bytes: 21217
  says: the family's other address runs code of the same 21,217 bytes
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
- who: r-f7af0a80, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-80, the reader who settled the row
  date: 2026-12-13
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Copy of the sThUSD family card in use: Tharwa Finance''s real mainnet sThUSD vault (named by the
    team''s README at a pinned commit), pointing at mainnet thUSD, with 56,405.22 sThUSD outstanding and 88,981.86
    thUSD held at the block - live state, unlike the removed stray deployment. PQ-19, INFORMATIONAL (the row was
    LOW): permit recovers the signer with ECDSA and requires it to equal the holder with no ERC-1271 path, so a
    holder whose account takes real code loses the permit shortcut while approve keeps working; a delegation keeps
    verifying; cooldownPeriod is 0 so the withdraw and redeem paths are on, and 14 transfers of shares were logged
    in the 90 days. Refuter agreed with no objections (13 attempts, 12 parts); reader settled from the sheet. Re-settled
    unchanged after its retraction from findings/: the filing waits for the row this card was added from to reach
    main; it files once this pull request merges.'
- who: "reader-80"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds for this contract: permit (source lines 59-62 re-read) recovers the EIP-712 Permit digest with OpenZeppelin's ECDSA.recover and reverts ERC2612InvalidSigner unless the recovered signer equals the holder, with neither ERC-1271 selector in the 21,217-byte code, while approve (ERC20.sol lines 120-124) sets the caller's own allowance without a signature - the PQ-19 shape: a holder whose account takes real code loses the permit path while approve keeps working, and an EIP-7702 delegation still recovers. The vault is live and check-backed: 56,405.22 sThUSD outstanding, 88,981.86 thUSD held (the unpriced thUSD explains the $0 header), not paused, cooldownPeriod 0 so the withdraw and redeem paths are on, and 14 transfers of shares in the 90 days with the last at block 26,278,800. The recovery forwards all its gas (not PQ-14). project=tharwa-finance comes from the team's verified source and its README at a pinned commit. INFORMATIONAL fits; whose left unset is honest. No other card covers this address."
  claims: "51dd745c36d70352693d846f302a1325744212089785d62c472f7767971165b1"
related: []
---

## What happens

This vault's share token lets a holder approve a spender by signed permit or a direct approve. permit recovers the signature with ECDSA and requires it to equal the holder, so a holder whose account takes real code loses the permit path; an EIP-7702 delegation keeps it working.

## Evidence

- [permit](https://etherscan.io/address/0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f#code) recovers the signer with ECDSA and requires it to equal the holder, with no ERC-1271 signature check beside it.
- [approve](https://etherscan.io/address/0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f#code) sets the caller's own allowance without a signature.
- [This vault](https://etherscan.io/token/0xf7af0a8079f12f19533b0df69ce7ee6718b0c46f) holds 88,981.86 thUSD against 56,405.22 sThUSD outstanding; 14 transfers of the shares were logged in the 90 days to the block, the last in block 26,278,800.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol, lines 42-65) builds the EIP-712 Permit digest from the holder's nonce, recovers the signer with OpenZeppelin's ECDSA.recover (line 59), which calls the ecrecover precompile (ECDSA.sol, line 148), and requires it to equal the owner named in the call (lines 60-62) before setting the approval; no stored key is compared and nothing asks the holder's account. approve (ERC20.sol, lines 120-124) sets the caller's own allowance without a signature. The verified source holds no isValidSignature call and the runtime code neither ERC-1271 selector, so when the change makes the precompile return nothing for an account with real code, ECDSA.recover reverts and permit fails for a holder whose account takes real code, while approve needs no signature; an account holding an EIP-7702 delegation still recovers. The recovery goes through Solidity's ecrecover, which forwards all its gas. State at the block: the token is live, paused() is false, 56,405.22 sThUSD are outstanding, the vault holds 88,981.86 thUSD of the mainnet thUSD named by asset(), cooldownPeriod is 0 so the standard withdraw and redeem paths are on, and 14 transfers of shares were logged in the 90 days to the block, the last in block 26,278,800.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for holders with real code: permit has no such branch and the code holds neither ERC-1271 selector (checks no-1271, no-1271-legacy).
- Ruled out: a rated issue instead of a notice: permit is the holder's own fresh act checked in the same call that uses it, not a signature another party holds and the contract re-checks; the recovery goes through Solidity's ecrecover, which forwards all its gas, and the code fixes no gas amount; the dossier lists no replays for this code.
- Ruled out: a second signature check hidden in the bytecode: the verified source is complete and its only signature verification is permit's ECDSA.recover; the silo the vault deploys holds cooled assets and checks no signature.
- Ruled out: not in use: 56,405.22 sThUSD are outstanding, the vault holds 88,981.86 thUSD, the vault is not paused, and 14 transfers of the shares were logged in the 90 days to the block.
- Ruled out: the family's other address 0x3f34758001e8850c0c350f2d19fdc9fd3e80e959, a stray deployment that points at the team's Sepolia thUSD and minted nothing, was settled separately; this card speaks for this address alone.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

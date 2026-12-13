---
id: newtoken-da611995-signed-shortcut-lost
format: 2
title: 'Unlaunched NewToken: permit would stop for holders whose accounts take real code'
status: confirmed
severity: INFORMATIONAL
justification: Nobody else holds it yet; once launched, holders moving to real code lose only permit and keep approve.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xda6119951984b895828d709e33d90e17d2171aaf'
  name: NewToken
  code: verified
  code_url: https://etherscan.io/address/0xda6119951984b895828d709e33d90e17d2171aaf#code
  copies: 1
  upgradeable: 'no'
  admin: '0x6ec38a4ffbd68e02d982941bc5dc1e0348c5b2bc'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: If you launch this token, tell holders to use approve, not permit, once their accounts take real code.
evidence_level: source
checks:
- id: permit-fn
  source: '0xda6119951984b895828d709e33d90e17d2171aaf'
  file: lib/solady/src/tokens/ERC20.sol
  line: 389
  has: function permit(
  says: the token has an EIP-2612 permit
  for:
  - evidence-1
  - what
- id: ecdsa
  source: '0xda6119951984b895828d709e33d90e17d2171aaf'
  file: lib/solady/src/tokens/ERC20.sol
  line: 448
  has: let t := staticcall(gas(), 1, 0x00, 0x80, 0x20, 0x20)
  says: permit calls the ecrecover precompile with all remaining gas
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0xda6119951984b895828d709e33d90e17d2171aaf'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 454
  - 456
  has: if iszero(eq(mload(returndatasize()), owner)) {
  says: permit reverts with InvalidPermit unless the recovered address is the owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: approve
  source: '0xda6119951984b895828d709e33d90e17d2171aaf'
  file: lib/solady/src/tokens/ERC20.sol
  lines:
  - 200
  - 203
  has: mstore(0x00, caller())
  says: approve sets the allowance of the caller, with no signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: mint
  source: '0xda6119951984b895828d709e33d90e17d2171aaf'
  file: src/newTkn.sol
  line: 61
  has: _mint(address(this), MAX_SUPPLY);
  says: the constructor mints the whole supply to the contract itself
  for:
  - what
- id: supply
  call: '0xda6119951984b895828d709e33d90e17d2171aaf'
  fn: totalSupply()(uint256)
  is: '1000000000000000000000000000'
  says: the supply is 1,000,000,000 NWTKN at the block
  for:
  - justification
  - what
- id: self-bal
  call: '0xda6119951984b895828d709e33d90e17d2171aaf'
  fn: balanceOf(address)(uint256)
  args:
  - '0xda6119951984b895828d709e33d90e17d2171aaf'
  is: '1000000000000000000000000000'
  says: the contract still holds its whole supply, so no other account holds any
  for:
  - justification
  - what
- id: no-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0xda6119951984b895828d709e33d90e17d2171aaf'
  is: '0'
  says: this address holds no ETH at the block
  for:
  - evidence-2
  - what
- id: hook-unset
  call: '0xda6119951984b895828d709e33d90e17d2171aaf'
  fn: hookAddress()(address)
  is: '0x0000000000000000000000000000000000000000'
  says: 'the hook is unset: loadLiquidity has never run here'
  for:
  - evidence-2
  - justification
  - what
- id: hook-set-src
  source: '0xda6119951984b895828d709e33d90e17d2171aaf'
  file: src/newTkn.sol
  line: 88
  has: hookAddress = _hook;
  says: loadLiquidity sets the hook
  for:
  - evidence-2
  - what
- id: load-src
  source: '0xda6119951984b895828d709e33d90e17d2171aaf'
  file: src/newTkn.sol
  lines:
  - 83
  - 86
  has: if (address(this).balance < 2 wei) revert InsufficientContractBalance();
  says: loadLiquidity is owner-only, runs once while the hook is unset, and needs at least 2 wei of ETH in the contract
  for:
  - action
  - evidence-2
  - what
- id: load-reverts
  call: '0xda6119951984b895828d709e33d90e17d2171aaf'
  fn: loadLiquidity(address)()
  args:
  - '0x0000000000000000000000000000000000004000'
  from: '0x6ec38a4ffbd68e02d982941bc5dc1e0348c5b2bc'
  reverts_with: '0x786e0a99'
  says: an owner call of loadLiquidity reverts at the block with InsufficientContractBalance()
  for:
  - evidence-2
  - what
- id: receive
  source: '0xda6119951984b895828d709e33d90e17d2171aaf'
  file: src/newTkn.sol
  line: 176
  has: receive() external payable {}
  says: the contract accepts ETH sent to it
  for:
  - what
- id: owner
  call: '0xda6119951984b895828d709e33d90e17d2171aaf'
  fn: owner()(address)
  is: '0x6ec38a4ffbd68e02d982941bc5dc1e0348c5b2bc'
  says: the owner is 0x6ec38a4ffbd68e02d982941bc5dc1e0348c5b2bc
  for:
  - action
  - what
- id: owner-code
  code: '0x6ec38a4ffbd68e02d982941bc5dc1e0348c5b2bc'
  is: delegation
  target: '0x63c0c19a282a1b52b07dd5a65b58948a07dae32b'
  says: the owner is an account with an EIP-7702 delegation
  for:
  - notes
- id: owner-nonce-before
  nonce: '0x6ec38a4ffbd68e02d982941bc5dc1e0348c5b2bc'
  at: 26306389
  is: 312
  says: the owner's nonce is 312 at block 26,306,389
  for:
  - what
- id: owner-nonce-after
  nonce: '0x6ec38a4ffbd68e02d982941bc5dc1e0348c5b2bc'
  at: 26306390
  is: 313
  says: the owner's nonce rose to 313 at block 26,306,390
  for:
  - what
- id: owner-nonce-now
  nonce: '0x6ec38a4ffbd68e02d982941bc5dc1e0348c5b2bc'
  is: 313
  says: the owner's nonce is 313 at the block
  for:
  - notes
- id: born-before
  code: '0xda6119951984b895828d709e33d90e17d2171aaf'
  at: 24412756
  is: empty
  says: no code at this address at block 24,412,756
  for:
  - notes
- id: born
  code: '0xda6119951984b895828d709e33d90e17d2171aaf'
  at: 24412757
  is: contract
  bytes: 9787
  says: this address holds its code from block 24,412,757
  for:
  - notes
- id: create-tx
  tx: '0xc7ba83b9c34e4476d24d42e68f4e59dbd4ba13458a99b44a8877ea067f3dcafc'
  ok: true
  says: the owner created this address in block 24,412,757
  for:
  - notes
- id: copy-born-before
  code: '0x6fbeab0ceb7a7d0363464fd3266fb60c6f7b4549'
  at: 24412783
  is: empty
  says: no code at the copy at block 24,412,783
  for:
  - notes
- id: copy-born
  code: '0x6fbeab0ceb7a7d0363464fd3266fb60c6f7b4549'
  at: 24412784
  is: contract
  bytes: 9771
  says: the copy holds its code from block 24,412,784
  for:
  - notes
- id: copy-tx
  tx: '0xdd91c81116eb8678850812732ed08f6c684f6200031ed8d081919023e2752218'
  ok: true
  says: the same owner created the copy in block 24,412,784
  for:
  - notes
- id: copy-name
  call: '0x6fbeab0ceb7a7d0363464fd3266fb60c6f7b4549'
  fn: name()(string)
  is: NewToken
  says: the copy is named NewToken
  for:
  - notes
- id: copy-symbol
  call: '0x6fbeab0ceb7a7d0363464fd3266fb60c6f7b4549'
  fn: symbol()(string)
  is: NWTKN
  says: the copy's symbol is NWTKN
  for:
  - notes
- id: copy-owner
  call: '0x6fbeab0ceb7a7d0363464fd3266fb60c6f7b4549'
  fn: owner()(address)
  is: '0x6ec38a4ffbd68e02d982941bc5dc1e0348c5b2bc'
  says: the copy has the same owner
  for:
  - notes
- id: copy-hook-before
  call: '0x6fbeab0ceb7a7d0363464fd3266fb60c6f7b4549'
  fn: hookAddress()(address)
  at: 24412795
  is: '0x0000000000000000000000000000000000000000'
  says: the copy's hook was unset at block 24,412,795
  for:
  - notes
- id: copy-hook-set
  call: '0x6fbeab0ceb7a7d0363464fd3266fb60c6f7b4549'
  fn: hookAddress()(address)
  at: 24412796
  is: '0x46c0a759bc3cd905642e2e0ec8edc74002e42044'
  says: 'the copy''s hook is set from block 24,412,796: it was launched then'
  for:
  - notes
- id: copy-load-tx
  tx: '0x576f955213e37c02f617922435dddee4851d94c357d01076e17a6816acac470c'
  to: '0x6fbeab0ceb7a7d0363464fd3266fb60c6f7b4549'
  ok: true
  says: the owner's call that launched the copy in block 24,412,796
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-da611995-2, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-60, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: NewToken (NWTKN) 0xda61: Solady permit is ECDSA only; approve stays open. Dormant: never launched;
    the contract holds its whole supply and no ETH, so no account holds any; loadLiquidity reverts InsufficientContractBalance,
    but the live owner (EIP-7702-delegated EOA) can fund it (receive open) and launch. The owner launched a later
    copy 0x6fbe (already a card). whose empty. LOW -> INFORMATIONAL PQ-19, liveness. The author first proposed removal
    as a retired copy; the removal refuters split (the second showed the owner can still launch), so the author
    redid it as a dormant notice, and the refuter then agreed.'
- who: "reader-60"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, codex: Verified permit/approve code and pinned checks support PQ-19 and the unlaunched, owner-restartable state; no duplicate finding exists."
  claims: "6699a43f7b68ba5ce40034c0a17e5c0260b47a5ad8cb3080bed9cfae5fa63227"
related: []
---

## What happens

NewToken was never launched: it holds its whole supply and no ETH, so no other account holds it. Its owner can still launch it by sending it 2 wei and calling loadLiquidity. Holders whose accounts then take real code lose permit and keep approve; an EIP-7702 delegation keeps permit working.

## Evidence

- [permit](https://etherscan.io/address/0xda6119951984b895828d709e33d90e17d2171aaf#code) accepts a signature only when ecrecover returns the owner; approve sets the caller's allowance with no signature.
- [loadLiquidity](https://etherscan.io/address/0xda6119951984b895828d709e33d90e17d2171aaf#code) never ran here: the hook is unset. An owner call reverts today with InsufficientContractBalance, as the contract holds no ETH.

## Reviewer notes

### Mechanism

permit (Solady ERC20, lines 389-469) checks the deadline, builds the EIP-712 digest with the owner's nonce, calls the ecrecover precompile with all gas (line 448) and reverts with InvalidPermit unless the returned address equals the owner named in the call (lines 454-456); then it sets the allowance. Under EIP-8151 ecrecover returns nothing for an owner with real code, so permit reverts with InvalidPermit for that owner. There is no ERC-1271 branch. approve (lines 186-209) sets the allowance of the caller with no signature. State at block 26,438,999: the constructor minted the whole 1,000,000,000 NWTKN to the contract itself (newTkn.sol line 61) and it still holds all of it; hookAddress is zero, so loadLiquidity (lines 83-90, owner-only, once, needs 2 wei in the contract) has never run; the contract holds no ETH, and an owner call of loadLiquidity reverts with InsufficientContractBalance. The contract accepts ETH through receive (line 176), so the owner can fund it and then launch it. The owner 0x6ec38a4ffbd68e02d982941bc5dc1e0348c5b2bc is an account with an EIP-7702 delegation; its nonce rose from 312 to 313 at block 26,306,390 and is 313 at the block.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for holders with code: permit has none (Solady ERC20 lines 389-469).
- Ruled out: a rated issue: the recovery forwards all gas (line 448), and no other party holds a permit that the token checks later.
- Ruled out: a removal as a retired copy: the owner created this address at block 24,412,757, created the same NewToken (NWTKN, same owner) at 0x6fbeab0ceb7a7d0363464fd3266fb60c6f7b4549 at block 24,412,784 and launched that copy at block 24,412,796; but the owner can still launch this address by funding it, so it is a dormant card. The launched copy is its own row.
- Ruled out: a closed path: hookAddress is zero, loadLiquidity is still callable by the owner, and the contract accepts ETH, so the launch guard can be met.
- Ruled out: recoveries on record: the dossier's scan, use and signers are empty for this address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

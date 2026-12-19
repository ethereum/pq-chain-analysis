---
id: zstable-167fed81-signed-shortcut-lost
format: 2
title: USDPARTY holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless a holder moves its account to real code, and the direct call keeps working.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  name: ZStable
  project: dollarize-fun
  code: verified
  code_url: https://etherscan.io/address/0x167fed813bc80c86538770bf79626a8d46db4b59#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell holders that permit stops once their account takes real code; a direct approve call keeps working.
evidence_level: source
checks:
- id: name-fn
  call: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  fn: name()(string)
  is: Party USD
  says: the token's public name
  for:
  - what
- id: permit-fn
  selector: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the deployed code has the permit function
  for:
  - what
- id: approve-fn
  selector: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  fn: approve(address,uint256)
  says: the deployed code has a direct approve
  for:
  - what
- id: no-1271
  bytecode: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  has: 1626ba7e
  absent: true
  says: the code holds no final ERC-1271 isValidSignature selector
  for:
  - evidence-2
  - what
- id: no-1271-legacy
  bytecode: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - what
- id: permit-recover
  source: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 130
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with ECDSA
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 154
  has: require(recoveredAddress != address(0) && recoveredAddress == owner, "INVALID_SIGNER");
  says: the recovered address must be the holder named in the call; a zero recovery fails and the call reverts
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-allowance
  source: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  file: lib/solmate/src/tokens/ERC20.sol
  line: 156
  has: allowance[recoveredAddress][spender] = value;
  says: permit sets that holder's allowance
  for:
  - evidence-1
- id: approve-direct
  source: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  file: lib/solmate/src/tokens/ERC20.sol
  lines:
  - 68
  - 69
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: vault-guard
  source: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  file: src/ZStable.sol
  lines:
  - 17
  - 20
  has: if (msg.sender != vault) revert OnlyVault();
  says: the mint and burn guard accepts only the vault address
  for:
  - evidence-3
- id: mint-burn
  source: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  file: src/ZStable.sol
  lines:
  - 29
  - 36
  has: external onlyVault
  says: mint and burn, the only supply changes, carry the vault-only guard
  for:
  - evidence-3
- id: vault-fn
  call: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  fn: vault()(address)
  is: '0xb5301a894a439f09f04ef1400f34c989ce163ed0'
  says: the vault that mints and burns, fixed in the constructor
  for:
  - evidence-3
- id: supply
  call: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  fn: totalSupply()(uint256)
  is: 4501200
  says: 'the token has a supply at this address: it is in use here'
  for:
  - what
- id: vault-balance
  call: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  fn: balanceOf(address)(uint256)
  args:
  - '0xB5301A894a439f09F04EF1400F34C989ce163ed0'
  is: 0
  says: the vault holds none of the token
  for:
  - what
- id: holder-2d55
  call: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  fn: balanceOf(address)(uint256)
  args:
  - '0x2d55ff35f78eeaf4ba0f07d5c64b4cc71584a969'
  is: 3000000
  says: the largest holder's balance at the block
  for:
  - notes
- id: holder-4abe
  call: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  fn: balanceOf(address)(uint256)
  args:
  - '0x4abec688d638bbc3bbcd9aceeffcc236cac3f579'
  is: 1500998
  says: the second holder's balance at the block
  for:
  - notes
- id: holder-sink
  call: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  fn: balanceOf(address)(uint256)
  args:
  - '0x000000000004444c5dc75cb358380d2e3de08a90'
  is: 202
  says: the sink contract's small remainder at the block
  for:
  - notes
- id: holder-96d5
  call: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  fn: balanceOf(address)(uint256)
  args:
  - '0x96d57389693f40ad5d782b05f114b7317645e4d0'
  is: 0
  says: the contract that received and spent tokens holds none at the block
  for:
  - notes
- id: holder-264e
  call: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  fn: balanceOf(address)(uint256)
  args:
  - '0x264eb1a2c4656b8051d66fcf8c900439ebc470e3'
  is: 0
  says: the spender contract holds none at the block
  for:
  - notes
- id: holder-2d55-code
  code: '0x2d55ff35f78eeaf4ba0f07d5c64b4cc71584a969'
  is: empty
  says: the largest holder is a plain address at the block
  for:
  - notes
- id: holder-4abe-code
  code: '0x4abec688d638bbc3bbcd9aceeffcc236cac3f579'
  is: empty
  says: the second holder is a plain address at the block
  for:
  - notes
- id: activity-first
  logs: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 25883565
  to: 25885564
  count: 15
  says: the token's first 2,000 blocks hold 15 transfer events
  for:
  - notes
- id: approvals-first
  logs: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  topic: '0x8c5be1e5ebec7d5bd14f71427d1e84f3dd0314c0f7b2291e5b200ac8c7c3b925'
  from: 25883565
  to: 25885564
  count: 2
  says: two approvals in the token's first 2,000 blocks
  for:
  - notes
- id: quiet-head
  logs: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  topic: '0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef'
  from: 26437000
  to: 26438999
  count: 0
  says: no transfers in the 2,000 blocks before the finding's block
  for:
  - notes
- id: approve-tx
  tx: '0xffed6216b85b886076fd76b87bb2ce7a53e9c2ef403dc69539be236eabce1181'
  to: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  ok: true
  says: a holder's direct approve call to the token succeeded
  for:
  - notes
- id: no-proxy
  storage: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: 0
  says: 'the EIP-1967 implementation slot is empty: not a proxy'
  for:
  - notes
- id: project-src
  source: '0x167fed813bc80c86538770bf79626a8d46db4b59'
  file: src/ZStable.sol
  line: 7
  has: dollarize.fun
  says: the verified source names the dollarize.fun project
  for:
  - project
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-167fed81, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-96, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: USDPARTY (ZStable-family Party USD) is not a proxy and its whole life ran in its first ~450 blocks:
    the refuter''s supply read shows 4,501,200 units held by two plain EOAs and a small sink (the Uniswap v4 PoolManager),
    the contract holds 0. Permit recovers with ecrecover and requires equality with the holder named, no ERC-1271,
    while direct approve survives; under EIP-8151 a holder whose account takes real code loses only the signed shortcut,
    so the PQ-19 migration notice at INFORMATIONAL stands. Fix: tell holders permit stops when their account takes
    real code, approve does not. Refuter agreed.'
- who: "reader-96"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: All checks re-ran ok at block 26438999: the verified ZStable code runs at the address itself (proxy slots empty, the row's proxy claim corrected), permit recovers with ecrecover and requires a non-zero recovery equal to the owner named (lines 130/154) with neither ERC-1271 selector present, approve writes the caller's allowance signature-free, and only the constructor-fixed vault mints or burns. Supply 4,501,200 base units sits with two plain EOAs and a sink, the vault holds none, and the sampled event history shows the token's whole life in its first 450 blocks with two direct approvals and no permit use. PQ-19 migration notice at INFORMATIONAL follows."
  claims: "eac63e7e72a5f3a735a2d9c536b7fb19eeb6537070316017d665b0dd374fb06d"
related: []
---

## What happens

Party USD lets a holder set an allowance by signed permit or by direct approve. A holder whose account takes real code loses permit: the recovery returns nothing; an EIP-7702 delegation keeps working. approve still works, so nothing is locked; its 4,501,200-unit supply is held outside the vault.

## Evidence

- [permit](https://etherscan.io/address/0x167fed813bc80c86538770bf79626a8d46db4b59#code) recovers the signer with ECDSA and requires it to equal the named holder before setting the allowance.
- [approve](https://etherscan.io/address/0x167fed813bc80c86538770bf79626a8d46db4b59#code) sets the caller's own allowance without a signature; no ERC-1271 selector is in the code.
- [Mint and burn](https://etherscan.io/address/0x167fed813bc80c86538770bf79626a8d46db4b59#code) accept only calls from the vault; the vault is fixed in the constructor.

## Reviewer notes

### Mechanism

permit (solmate ERC20, lines 116-160) recovers the signer with ecrecover (line 130) and requires the recovered address to be non-zero and equal to the owner named in the call (line 154) before setting allowance[owner][spender] (line 156); approve (lines 68-74) sets allowance[msg.sender][spender] with no signature. Under EIP-8151 the recovery of an account with real code returns nothing, so the require at line 154 fails and permit reverts with INVALID_SIGNER; an EIP-7702 delegation still recovers. The token is ZStable, a solmate ERC20 with six decimals whose immutable vault, fixed in the constructor, alone can mint or burn (onlyVault, lines 17-20); vault() reads 0xb5301a894a439f09f04ef1400f34c989ce163ed0 at the block. The address is not a proxy: the EIP-1967 slots are empty and the only ecrecover in the verified source is inside permit. At block 26,438,999 the supply is 4,501,200 base units (4.5012 at six decimals), held by two plain addresses (3,000,000 and 1,500,998) and a 202-unit remainder at a sink contract; the vault holds none. Every event the sampled windows show falls in blocks 25,883,565-25,884,011, the token's first 450: 15 transfers and 2 approvals, both direct approve calls (one an EOA's call to the token itself, tx 0xffed6216...e1181; the other inside a called contract that cannot sign for its own address). No permit use is on record.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: The row's proxy claim: the EIP-1967 slots are empty at the block and the dossier names no implementation; the address runs the token itself. The not-affected CoreDeployer row (0xe5fd8102...e9c2) covers another address.
- Ruled out: An ERC-1271 or code-test path: neither isValidSignature selector (0x1626ba7e, 0x20c13b0b) is in the code and the source of permit has no such branch.
- Ruled out: PQ-15, PQ-17, PQ-20 and PQ-21 do not fit: permit compares the recovery with the owner named in the call and uses it in the same call; there is no stored or replaceable key and no account's own logic.
- Ruled out: PQ-14 does not fit: the recovery is a plain ecrecover call with no fixed gas stipend.
- Ruled out: An unused copy: the supply is 4,501,200 and the five addresses that ever received tokens (3,000,000 + 1,500,998 + 202 + 0 + 0) sum to it, matching the creation burst event by event; the vault holds none.
- Ruled out: A signed function left out: the only ecrecover in the verified source is inside permit.
- Ruled out: Later activity: sampled 2,000-block windows across the token's life after the burst (25,885,565 and 25,887,565, 25,889,565, 25,900,000, 26,000,000, 26,100,000, 26,200,000, 26,300,000, 26,400,000, and 26,436,999 to the head) show no events; the five balances equal the burst's nets, so a later transfer would have to cancel out address by address.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

---
id: dummyerc20-7229e34d-signed-shortcut-lost
format: 2
title: DummyERC20 holders whose accounts take real code lose permit, keep approve
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if a holder moves its account to real code, and approve still sets the allowance.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x7229e34dffc6338f2b33a22d40a9657d4e08b0e9'
  name: DummyERC20
  code: verified
  code_url: https://etherscan.io/address/0x7229e34dffc6338f2b33a22d40a9657d4e08b0e9#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders that permit stops working once their account takes real code; approve sent from the account
  still works.
evidence_level: source
checks:
- id: permit-recover
  source: '0x7229e34dffc6338f2b33a22d40a9657d4e08b0e9'
  file: lib/forge-std/src/mocks/MockERC20.sol
  line: 111
  has: address recoveredAddress = ecrecover(
  says: permit recovers the signer with the ecrecover precompile
  for:
  - evidence-1
  - what
- id: permit-match
  source: '0x7229e34dffc6338f2b33a22d40a9657d4e08b0e9'
  file: lib/forge-std/src/mocks/MockERC20.sol
  lines:
  - 135
  - 137
  has: recoveredAddress == owner, "INVALID_SIGNER");
  says: permit sets the allowance only when the recovered address equals the owner
  for:
  - action
  - evidence-1
  - justification
  - what
- id: deadline
  source: '0x7229e34dffc6338f2b33a22d40a9657d4e08b0e9'
  file: lib/forge-std/src/mocks/MockERC20.sol
  line: 109
  has: require(deadline >= block.timestamp, "PERMIT_DEADLINE_EXPIRED");
  says: the only other guard on permit is the signed deadline
  for:
  - what
- id: approve
  source: '0x7229e34dffc6338f2b33a22d40a9657d4e08b0e9'
  file: lib/forge-std/src/mocks/MockERC20.sol
  lines:
  - 71
  - 72
  has: allowance[msg.sender][spender] = amount;
  says: approve sets the caller's own allowance without a signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: mint
  source: '0x7229e34dffc6338f2b33a22d40a9657d4e08b0e9'
  file: script/foundry-scripts/DeployMerkleDistributor.s.sol
  lines:
  - 22
  - 23
  has: function mint(address to, uint256 amount) external {
  says: mint is external with no access check
  for:
  - what
- id: name
  call: '0x7229e34dffc6338f2b33a22d40a9657d4e08b0e9'
  fn: name()(string)
  args: []
  is: DummyERC20
  says: the token names itself DummyERC20
  for:
  - what
- id: eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args:
  - '0x7229e34dffc6338f2b33a22d40a9657d4e08b0e9'
  is: 0
  says: the token holds no ETH
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
  pattern: PQ-19
reviews:
- who: r-7229e34d, the row's refuter
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-136, the reader who settled the row
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: PQ-19 notice: DummyERC20 permit ecrecover-only, approve open; public mint, supply about 1.31e27,
    not a proxy. LOW -> INFORMATIONAL. Refuter agrees.'
- who: "reader-136"
  date: 2026-12-16
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: dummyerc20-7229e34d-signed-shortcut-lost: every check holds at the block; the signed path recovers with ECDSA only, the direct call stays open, no ERC-1271 path, so a PQ-19 notice"
  claims: "3c9061416f3e7ce925e121978faf208e4fbd8e88a590c696a511257f2cb0e040"
related: []
---

## What happens

DummyERC20 is a placeholder token whose mint anyone can call; it holds no ETH. Its permit sets an allowance from the holder's ECDSA signature before a deadline. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps it, and approve from the account still works.

## Evidence

- [permit](https://etherscan.io/address/0x7229e34dffc6338f2b33a22d40a9657d4e08b0e9#code) recovers the signer with ecrecover and requires it to equal the owner.
- [approve](https://etherscan.io/address/0x7229e34dffc6338f2b33a22d40a9657d4e08b0e9#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

DummyERC20 (script DeployMerkleDistributor.s.sol, lines 17-25) extends forge-std's MockERC20 and adds a mint with no access check. permit (MockERC20.sol, lines 105-140) requires deadline >= block.timestamp, recovers the signer with the ecrecover precompile over the EIP-712 Permit digest with nonces[owner]++, requires recoveredAddress != 0 and == owner, then sets allowance[owner][spender]. There is no pause, role or ERC-1271 branch on this path. approve (lines 71-77) sets allowance[msg.sender][spender] with no signature, so an owner whose account takes real code keeps the same act by a direct call. Under EIP-8151 ecrecover returns nothing for an account with real code, so permit reverts with INVALID_SIGNER for it; a 7702 delegation still recovers. At block 26,438,999 the token reports name DummyERC20, totalSupply about 1.31e27, and holds 0 ETH.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for owners with code: permit has none (lines 105-140), so this is not a not-affected case.
- Ruled out: a fixed gas amount: permit uses the plain ecrecover builtin, which forwards all gas.
- Ruled out: a pause or role on permit: none exists in MockERC20 or DummyERC20; only the deadline and the nonce guard it.
- Ruled out: a proxy: the tool read no proxy slots and no DELEGATECALL; the address is the token itself.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-16: reviewed again and rewritten from checks that were re-run.

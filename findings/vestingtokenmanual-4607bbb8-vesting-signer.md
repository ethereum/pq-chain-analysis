---
id: vestingtokenmanual-4607bbb8-vesting-signer
format: 2
title: VestingTokenManual pays any claim an admin ECDSA key signs
status: confirmed
severity: MEDIUM
justification: Admin ECDSA keys sign claims of any amount; the owner can only swap admin keys, so the fix is a new deployment.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x4607bbb84f2c852e1cc25f90082387d362992ddd"
  name: "VestingTokenManual"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x4607bbb84f2c852e1cc25f90082387d362992ddd#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0xe758189744a11e417907cdc2620c8791d605f173"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Redeploy with a post-quantum check of the operator key and move the unclaimed tokens to it.
evidence_level: source
checks:
- id: recover
  source: "0x4607bbb84f2c852e1cc25f90082387d362992ddd"
  file: "contracts/VestingTokenManual.sol"
  line: 60
  has: "return ecrecover(msgHash, v, r, s);"
  says: "the claim signature is recovered with ecrecover only"
  for: [what, evidence-1, justification]
- id: admin-check
  source: "0x4607bbb84f2c852e1cc25f90082387d362992ddd"
  file: "contracts/VestingTokenManual.sol"
  line: 48
  has: "require(isAdmin[signer], \"MM: invalid signer\");"
  says: "any address on the admin list may sign a claim"
  for: [what, evidence-1]
- id: pay
  source: "0x4607bbb84f2c852e1cc25f90082387d362992ddd"
  file: "contracts/VestingTokenManual.sol"
  line: 50
  has: "token.safeTransfer(user, amount);"
  says: "the claim pays the signed amount to the signed user from the pool"
  for: [what, evidence-1]
- id: add-admin
  source: "0x4607bbb84f2c852e1cc25f90082387d362992ddd"
  file: "contracts/VestingTokenManual.sol"
  line: 20
  has: "function addAdmin(address user) public onlyOwner{"
  says: "the owner can only add or remove ECDSA admin addresses"
  for: [justification, action]
- id: token
  call: "0x4607bbb84f2c852e1cc25f90082387d362992ddd"
  fn: token()(address)
  is: "0x059956483753947536204e89bfad909e1a434cc6"
  says: "the pool token"
  for: [what, notes]
- id: owner
  call: "0x4607bbb84f2c852e1cc25f90082387d362992ddd"
  fn: owner()(address)
  is: "0xe758189744a11e417907cdc2620c8791d605f173"
  says: "the owner"
  for: [action, notes]
- id: owner-admin
  call: "0x4607bbb84f2c852e1cc25f90082387d362992ddd"
  fn: isAdmin(address)(bool)
  args: ["0xe758189744a11e417907cdc2620c8791d605f173"]
  is: true
  says: "the owner is on the admin list, so its key signs claims"
  for: [what, evidence-2]
- id: owner-code
  code: "0xe758189744a11e417907cdc2620c8791d605f173"
  is: empty
  says: "the owner and admin is an account without code"
  for: [evidence-2, notes]
- id: pool
  call: "0x059956483753947536204e89bfad909e1a434cc6"
  fn: balanceOf(address)(uint256)
  args: ["0x4607bbb84f2c852e1cc25f90082387d362992ddd"]
  is: 6317403688800000000000
  says: "the contract holds 6,317.403689 ML"
  for: [what, notes]
- id: symbol
  call: "0x059956483753947536204e89bfad909e1a434cc6"
  fn: symbol()(string)
  is: "ML"
  says: "the token symbol"
  for: [notes]
- id: funding
  logs: "0x059956483753947536204e89bfad909e1a434cc6"
  topic: "0xddf252ad1be2c89b69c2b068fc378daa952ba7f163c4a11628f55a4df523b3ef"
  from: 16894887
  to: 16894887
  has: "cc0875b874658a994aca25c1491c40e113d25e7a"
  says: "one account pushed the pool's 17,636.5 ML in across four deposits after deployment"
  for: [whose, notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28275-d602-7285-b849-d9216feca6ba, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claim recovers with ecrecover and requires isAdmin, the owner is an admin at the block, and the funding and pool checks re-ran ok"
  claims: "a9339045b7e94656892c2ad605d815109c92926e941e552213f3470405ad902a"
related:
- vestingtokenmanual-4607bbb8-rotate-signer-before-migrating
---

## What happens

This contract pays tokens to whoever brings a claim signed by an admin key, checked with ecrecover. The claim names the user and the amount. A quantum attacker who recovers an admin key can sign a claim for everything it holds (6,317.403689 ML).

## Evidence

- [claim](https://etherscan.io/address/0x4607bbb84f2c852e1cc25f90082387d362992ddd#code) recovers the signer with ecrecover, requires isAdmin and pays the signed amount; no allocation is stored.
- [The owner](https://etherscan.io/address/0xe758189744a11e417907cdc2620c8791d605f173) 0xe7581897, an account without code, is itself an admin at the block.

## Reviewer notes

### Mechanism

claim(user, amount, signature, id) (lines 31-51) has no caller check. It hashes ("CLAIM_TOKEN", user, amount, id) as an eth_sign message, recovers the signer with ecrecover (line 60) and requires isAdmin[signer] (line 48); only a used-signature flag is stored, so a fresh id gives a fresh claim. It then transfers amount of token to user (line 50). The constructor makes the deployer an admin; addAdmin and removeAdmin (onlyOwner) change the list, but every admin is still an ECDSA key, and the contract has no withdrawal for the owner, so the tokens already inside can leave only through claims.

### Checks

- eth_getCode at block 26,641,000: 2,958 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,641,000: 0xe758189744a11e417907cdc2620c8791d605f173
- Sourcify/Blockscout/Routescan for 0x4607bbb84f2c852e1cc25f90082387d362992ddd: verified, name VestingTokenManual
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,641,000: token() is 0x059956483753947536204e89bfad909e1a434cc6, holding 6,317.403689 ML here (not a priced token, so value.usd reads 0).
- Ruled out: an ERC-1271 or other scheme on the claim path; ecrecover only. No owner withdrawal exists, so the owner can stop new claims only by removing every admin.
- Not read: the full admin list (a mapping; only the owner was read).
- whose: one account (0xcc0875b874658a994aca25c1491c40e113d25e7a) pushed the pool's 17,636.505464 ML in across four deposits right after deployment (a scan of the token's transfers into the contract over its whole life found only those), and the tokens leave only through claims that name their user and amount.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-17: judgment written for discover task #3233 by casparschwa's agent.
- 2026-12-17: confirmed; whose read from the funding scan (task #3245).

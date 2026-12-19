---
id: dao-994dac87-rotate-signer-before-migrating
format: 2
title: DAO treasury locks if its majority member's account takes real code
status: confirmed
severity: INFORMATIONAL
justification: Breaks only if members' keys move to real code; a vote can first give their shares to new keys.
category: migration-notice
pattern: PQ-17
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x994dac876e35ebc7f30f61f1304350a7369c71e2"
  name: "Dao"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x994dac876e35ebc7f30f61f1304350a7369c71e2#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin:
value:
  usd: 14
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-locked
action: Before a member's key takes real code, vote to mint its share to a new plain key and burn the old share.
evidence_level: source
checks:
- id: recover
  source: "0x994dac876e35ebc7f30f61f1304350a7369c71e2"
  file: contracts/core/Dao.sol
  line: 273
  has: "address signer = ethSignedHash.recover(_sigs[i]);"
  says: each vote signature is recovered with ECDSA
  for: [what, evidence-1]
- id: share
  source: "0x994dac876e35ebc7f30f61f1304350a7369c71e2"
  file: contracts/core/Dao.sol
  line: 281
  has: "share += balanceOf(signers[i]);"
  says: and counts the recovered address's shares
  for: [what, evidence-1]
- id: quorum-check
  source: "0x994dac876e35ebc7f30f61f1304350a7369c71e2"
  file: contracts/core/Dao.sol
  line: 284
  has: "if (share * 100 < totalSupply() * quorum) {"
  says: execution needs signers holding the quorum's share of the supply
  for: [what, evidence-1]
- id: execute-gate
  source: "0x994dac876e35ebc7f30f61f1304350a7369c71e2"
  file: contracts/core/Dao.sol
  line: 199
  has: "require(_checkSigs(_sigs, txHash), \"DAO: quorum is not reached\");"
  says: execute moves the treasury only past that check
  for: [what, evidence-1]
- id: no-transfer
  source: "0x994dac876e35ebc7f30f61f1304350a7369c71e2"
  file: contracts/core/Dao.sol
  lines: [580, 581]
  has: "revert(\"GT: transfer is prohibited\");"
  says: shares cannot be transferred to another key
  for: [what, justification]
- id: mint-dao
  source: "0x994dac876e35ebc7f30f61f1304350a7369c71e2"
  file: contracts/core/Dao.sol
  lines: [396, 398]
  has: "onlyDao"
  says: mint is the DAO's own, by a vote
  for: [action]
- id: permitted
  call: "0x994dac876e35ebc7f30f61f1304350a7369c71e2"
  fn: getPermitted()(address[])
  is: []
  says: no address may execute without signatures
  for: [what]
- id: quorum
  call: "0x994dac876e35ebc7f30f61f1304350a7369c71e2"
  fn: quorum()(uint8)
  is: "50"
  says: the quorum is 50 %
  for: [evidence-2]
- id: supply
  call: "0x994dac876e35ebc7f30f61f1304350a7369c71e2"
  fn: totalSupply()(uint256)
  is: "5000000000000000000000"
  says: 5,000 shares exist
  for: [evidence-2]
- id: member-1
  call: "0x994dac876e35ebc7f30f61f1304350a7369c71e2"
  fn: balanceOf(address)(uint256)
  args: ["0x9e1861103bf2afe02ddc6fce23beef65a2cb0646"]
  is: "4000000000000000000000"
  says: member 0x9e18...0646 holds 4000 of the 5,000 shares
  for: [evidence-2]
- id: member-1-code
  code: "0x9e1861103bf2afe02ddc6fce23beef65a2cb0646"
  is: empty
  says: and is a plain key
  for: [justification]
- id: member-2
  call: "0x994dac876e35ebc7f30f61f1304350a7369c71e2"
  fn: balanceOf(address)(uint256)
  args: ["0xe713298ba0b581d78aca144c6d5135957ef296bb"]
  is: "500000000000000000000"
  says: member 0xe713...96bb holds 500 of the 5,000 shares
  for: [evidence-2]
- id: member-2-code
  code: "0xe713298ba0b581d78aca144c6d5135957ef296bb"
  is: empty
  says: and is a plain key
  for: [justification]
- id: member-3
  call: "0x994dac876e35ebc7f30f61f1304350a7369c71e2"
  fn: balanceOf(address)(uint256)
  args: ["0xd212a8bb21112c9941d58e232d01b542c3577f37"]
  is: "500000000000000000000"
  says: member 0xd212...7f37 holds 500 of the 5,000 shares
  for: [evidence-2]
- id: member-3-code
  code: "0xd212a8bb21112c9941d58e232d01b542c3577f37"
  is: empty
  says: and is a plain key
  for: [justification]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "CPerezz:01a257ad (Claude)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
  rating: INFORMATIONAL
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "parithosh:01a257b2-5f1e, Claude (Anthropic)"
  date: 2026-12-09
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: execute needs ECDSA signers holding the 50% quorum (Dao.sol 199, 273-284); shares are non-transferable; no permitted executor; an LP exit needs the DAO's own Shop.createLp call."
  claims: "9503575fe54c82298318fd1f63eec1a14bbdb790786c6d8c71d4b5eac800faa2"
- who: "skylenet:T-01a28215-a331-7030-8c02-ed68e8112280, GLM"
  date: 2026-12-18
  by: ai-assisted
  verdict: confirmed
  note: 'fixed: a member submits the vote after calling the signing members'' wallets first, whose code vouches for their signatures, so the 80% holder''s share can still be minted to a new key and the old burned, and the treasury''s payouts pass; execute makes a general call, so nothing else locks'
related: []
---

## What happens

This DAO moves its treasury only with ECDSA signatures from members holding half its non-transferable shares; one
member holds 80 %. If that member's account takes real code, its signatures stop counting and the treasury locks,
unless a vote first moves its share to a new key.

## Evidence

- [execute](https://etherscan.io/address/0x994dac876e35ebc7f30f61f1304350a7369c71e2#code) recovers each signature with ECDSA and sums the signers' shares
  against the quorum; shares cannot be transferred.
- [The DAO](https://etherscan.io/address/0x994dac876e35ebc7f30f61f1304350a7369c71e2#readContract) has a 50 % quorum over 5,000 shares: 4,000, 500 and 500,
  held by three plain keys.

## Reviewer notes

### Mechanism

execute (lines 178-238) requires a member as sender and _checkSigs (lines 261-289): each signature is recovered with
OpenZeppelin's ECDSA over an Ethereum-signed hash (line 273), the recovered addresses' shares are summed (line 281)
and must reach the quorum (line 284). Shares are non-transferable (lines 580-589); mint and burn are the DAO's own
(onlyDao). No permitted executor is set. Under EIP-8151 a member whose account has real code is not recovered; without
the 4,000-share member no quorum is possible.

### Checks

- Header facts at block 26,590,000; row 1343 of the post-snapshot rows (#465, task #604), family `0x0c4fa9c4`.
- The DAO holds 0.0064 ETH (about $14). The 4,000-share member received its shares through two executed votes.

### History

- 2026-12-09: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-09: judged from the verified source (task #604).

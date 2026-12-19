---
id: pendleberavedaethsy-14c1878b-signed-shortcut-lost
format: 2
title: Pendle SY permit stops working for holders whose accounts take real code
status: confirmed
severity: INFORMATIONAL
justification: Only the signed approval is lost when a holder moves to real code; a direct approve call still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x14c1878bd3f989d0d2199c537ea1a6d3b5225d05'
  name: PendleBeraVedaETHSY
  code: verified
  code_url: https://etherscan.io/address/0x43cc3879e1bb7b8b3ae83669d6e92f2b6b6f455c#code
  proxy_of: '0x43cc3879e1bb7b8b3ae83669d6e92f2b6b6f455c'
  copies: 4
  family: fc468e67a525ee0cc17b13b3bafb30c1
  upgradeable: 'yes'
  admin: '0xa28c08f165116587d4f3e708743b4dee155c5e64'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 30
impact: liveness
action: Tell holders who move their accounts to real code to call approve directly instead of signing a permit.
evidence_level: source
checks:
- id: permit-recover
  source: '0x43cc3879e1bb7b8b3ae83669d6e92f2b6b6f455c'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  line: 51
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer of the EIP-712 permit with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-eq
  source: '0x43cc3879e1bb7b8b3ae83669d6e92f2b6b6f455c'
  file: contracts/sy/contracts/core/erc20/PendleERC20PermitUpg.sol
  lines:
  - 52
  - 54
  has: 'require(signer == owner, "ERC20Permit: invalid signature");'
  says: the recovered address must equal the owner before the allowance is set
  for:
  - evidence-1
  - what
- id: approve
  source: '0x43cc3879e1bb7b8b3ae83669d6e92f2b6b6f455c'
  file: contracts/sy/contracts/core/erc20/PendleERC20Upg.sol
  lines:
  - 144
  - 146
  has: _approve(owner, spender, amount);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  bytecode: '0x43cc3879e1bb7b8b3ae83669d6e92f2b6b6f455c'
  has: 1626ba7e
  absent: true
  says: the implementation never asks a signer through ERC-1271
  for:
  - what
- id: no-1271-shifted
  bytecode: '0x43cc3879e1bb7b8b3ae83669d6e92f2b6b6f455c'
  has: 0b135d3f
  absent: true
  says: the shifted form of the ERC-1271 selector is absent too
  for:
  - what
- id: supply
  call: '0x14c1878bd3f989d0d2199c537ea1a6d3b5225d05'
  fn: totalSupply()(uint256)
  is: '16104898840725112370'
  says: holders own about 16.1 SY shares at the block
  for:
  - whose
- id: backing
  call: '0x83599937c2c9bea0e0e8ac096c6f32e86486b410'
  fn: balanceOf(address)(uint256)
  args:
  - '0x14c1878bd3f989d0d2199c537ea1a6d3b5225d05'
  is: '16104898840725112370'
  says: 'the SY holds liquidBeraETH equal to its supply: the holders'' deposits'
  for:
  - whose
- id: not-paused
  call: '0x14c1878bd3f989d0d2199c537ea1a6d3b5225d05'
  fn: paused()(bool)
  is: 'false'
  says: the token is not paused at the block
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-14c1878b, the row's refuter
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-73, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Pendle SY (liquidBeraETH): permit accepts only an ECDSA signature recovering the owner, with no ERC-1271
    path; a holder whose account takes real code loses permit but can still approve directly (no pause guard). The
    holders'' liquidBeraETH backs the supply. PQ-19, INFORMATIONAL. Kept; the refuter agreed. Three other addresses
    run this code; not covered here.'
- who: "reader-73"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit recovers and requires signer == owner (PendleERC20PermitUpg.sol:51-54); approve (PendleERC20Upg.sol:144-146) sets the allowance directly; no 1271; not paused."
  claims: "48ad6395499bdee3b091bbcb159cf1a347e455e545d6a16cac831be361ad0361"
related: []
---

## What happens

This Pendle SY token lets a holder approve a spender with a permit: an ECDSA signature whose recovered address must equal the holder. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working, and approve by a direct call stays open.

## Evidence

- [permit](https://etherscan.io/address/0x43cc3879e1bb7b8b3ae83669d6e92f2b6b6f455c#code) recovers the signer with ECDSA and requires it to equal the owner before approving.
- [approve](https://etherscan.io/address/0x43cc3879e1bb7b8b3ae83669d6e92f2b6b6f455c#code) sets the caller's allowance with no signature.

## Reviewer notes

### Mechanism

The proxy runs PendleBeraVedaETHSY, which inherits PendleERC20PermitUpg. permit (PendleERC20PermitUpg.sol, lines 36-55) builds the EIP-712 hash, recovers the signer with ECDSA.recover, requires it to equal owner, then calls _approve. approve (PendleERC20Upg.sol, lines 144-148) sets the caller's own allowance through the same _approve with no signature. Approvals do not pass through the pause hook (_beforeTokenTransfer guards transfers only), and the token is not paused at the block. At the block the SY has a supply of about 16.1 shares and holds the same amount of liquidBeraETH, the holders' deposits.

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: an ERC-1271 path for owners with code: the implementation bytecode contains neither 1626ba7e nor its shifted form 0b135d3f.
- Ruled out: a paused token: paused() returns false at the block, and approve and permit do not go through the pause hook.
- Ruled out: an unused address: the proxy points at the implementation and has a non-zero supply at the block.
- Ruled out: a rated issue: permit forwards all gas to the recovery through OpenZeppelin ECDSA, and no replay of this address is recorded; nothing fails under the change with nobody migrating.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

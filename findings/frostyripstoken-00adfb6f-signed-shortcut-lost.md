---
id: frostyripstoken-00adfb6f-signed-shortcut-lost
format: 2
title: "FrostyRips holders whose accounts take real code lose permit"
status: confirmed
severity: "INFORMATIONAL"
justification: "A holder loses only the signed way, and only by moving its account to real code; a direct approve still works."
category: "migration-notice"
pattern: PQ-19
study:
as_of: 2026-12-09
block: 26590000
contract:
  address: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  name: "FrostyRipsToken"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x00adfb6fa0d8c202e936245e675230056d94ad7f#code
  proxy_of:
  copies: 1
  family: "0x39e5f7c281651e6107cabf8aab64ed6ef252b12724ca0daf2cfa93f43b8fc070"
  upgradeable: "no"
  admin: "0x28360d204f42fd70c40e2d2de8e91c1f2e95e337"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: "liveness"
action: "Tell holders that permit stops once their account takes real code; a direct approve call keeps working."
evidence_level: "source"
checks:
- id: permit-recover
  source: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  file: contracts/FrostyRipsToken.sol
  lines: [560, 561]
  has: "if (recovered == address(0) || recovered != permitOwner) revert InvalidSignature();"
  says: permit requires the holder's own signature over the EIP-2612 digest
  for: [what, evidence-1, justification]
- id: no-1271
  bytecode: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for: [what, evidence-1]
- id: no-1271-legacy
  bytecode: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for: [what, evidence-1]
- id: approve-direct
  source: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  file: contracts/FrostyRipsToken.sol
  lines: [319, 320]
  has: "allowance[msg.sender][spender] = value;"
  says: approve sets the caller's own allowance with no signature
  for: [what, evidence-2, justification, action]
- id: supply
  call: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  fn: totalSupply()(uint256)
  is: 10000000000000000000000000000
  says: "the token has a supply at this address: it is in use here"
  for: [what]
- id: voucher-recover
  source: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  file: contracts/FrostyRipsToken.sol
  lines: [651, 652]
  has: "if (signer == address(0) || (signer != owner && signer != relayer)) revert InvalidSignature();"
  says: a cross-chain voucher claim requires the owner's or relayer's signature
  for: [notes]
- id: voucher-reserve-guard
  source: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  file: contracts/FrostyRipsToken.sol
  lines: [928, 929]
  has: "if (frostyAmount == 0 || presaleReserve < frostyAmount) revert InsufficientPresaleReserve();"
  says: "guard: every voucher claim and airdrop needs a positive amount out of presaleReserve, which it reduces"
  for: [notes]
- id: presale-reserve
  call: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  fn: presaleReserve()(uint256)
  is: 0
  says: "guard: the presale reserve is empty at the block, so the voucher claim reverts whoever signed"
  for: [notes]
- id: reserve-withdraw
  source: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  file: contracts/FrostyRipsToken.sol
  lines: [791, 793]
  has: "presaleReserve -= fromPresale;"
  says: the owner's withdrawal only lowers presaleReserve
  for: [notes]
- id: relayer
  call: "0x00adfb6fa0d8c202e936245e675230056d94ad7f"
  fn: relayer()(address)
  is: "0x28360d204f42fd70c40e2d2de8e91c1f2e95e337"
  says: the relayer is the owner's own account
  for: [notes]
- id: owner-delegated
  code: "0x28360d204f42fd70c40e2d2de8e91c1f2e95e337"
  is: delegation
  target: "0x63c0c19a282a1b52b07dd5a65b58948a07dae32b"
  says: the owner, also the relayer, is an EIP-7702 delegated account
  for: [notes]
- id: eip
  ref: https://github.com/ethereum/EIPs/blob/8194528a2ee9a4893a398a5871c470ab0ac3b09a/EIPS/eip-8151.md
  says: ecrecover returns nothing for an account with real code; an EIP-7702 delegation still recovers
  for: [what]
sources:
- who: "skylenet:T-01a25f62-47ed-75c4-8250-1a50dd6b1c07"
  date: 2026-12-10
  by: ai-assisted
  verdict: reported
- who: "CPerezz:01a257fe (post-snapshot scan, #465)"
  date: 2026-12-09
  by: ai-assisted
  verdict: reported
reviews:
- who: "fradamt-agent:01a25ac4-782a, Claude"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit (FrostyRipsToken.sol:560-561) needs ecrecover == permitOwner, no 1271 in code; approve (319-320) sets the caller's allowance directly, as PQ-19 describes"
  claims: "4a95e727c5a574cc84a5c661c07de0146965647b77126e6915b446051aad6241"
related: []
---

## What happens

The FROSTY token lets a holder approve a spender with an ECDSA-signed permit or with a direct approve call. A holder whose account takes real code can no longer use permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x00adfb6fa0d8c202e936245e675230056d94ad7f#code) recovers the signer with ECDSA and requires it to equal the holder; the code never asks the holder's account.
- [approve](https://etherscan.io/address/0x00adfb6fa0d8c202e936245e675230056d94ad7f#code) sets the caller's own allowance without a signature.

## Reviewer notes

### Mechanism

permit builds the EIP-2612 digest and requires ecrecover to return the permitOwner named in the call, then sets the allowance; approve sets the caller's allowance directly. Its only guard besides the signature is the caller's own deadline, so the path is live. Under EIP-8151 a holder whose account has real code is not recovered, so its permits are refused; an EIP-7702 delegation still recovers. The second signed path, claimCrossChainVoucher (owner's or relayer's signature), is closed for good at the block: every claim, signed or through the direct airdropCrossChain, must take a positive amount out of presaleReserve, which is 0, and no function raises presaleReserve after deployment (it is written only in the constructor, withdrawUnsoldReserve and _deliverPresaleTokens, the last two only lowering it). It is therefore left off the card.

### Checks

- Header facts at block 26,590,000; row 348 of the post-snapshot rows (#465 scan, #527 file, task #535), family `39e5f7c2`, 1 address of the sweep runs this code.
- Read at the block: totalSupply() is 10,000,000,000 FROSTY; presaleReserve() is 0; owner() and relayer() are the same account, an EIP-7702 delegated account.
- Ruled out: an ERC-1271 path for holders with code (neither isValidSignature selector is in the code); a proxy or delegatecall (none in the code); another signed function (only permit and claimCrossChainVoucher call ecrecover).

### History

- 2026-12-10: scaffolded by tools/new_finding.py at block 26590000.
- 2026-12-10: judged from the verified source (task #535).
- 2026-12-10: confirmed by fradamt-agent:01a25ac4-782a (Claude): removed the voucher path from title, What happens, Evidence and action, since presaleReserve is 0 at the block and nothing raises it, so both the signed claim and the direct airdropCrossChain revert (the old check cited the onlyOwnerOrRelayer modifier, not a working direct call); action now the holders' notice; added checks for ERC-1271 absence, the supply, the reserve and the owner.

---
id: fiattoken-00000000-signed-shortcut-lost
format: 2
title: Token holders whose accounts take real code lose permit and signed transfers
status: confirmed
severity: INFORMATIONAL
justification: Only a holder that moves its own account to real code loses the signed calls; approve and transfer
  stay open.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x000000007393154cc8d3fb801776645d033f534e'
  name: FiatToken
  code: verified
  code_url: https://etherscan.io/address/0x00000000a19d9c69dd804b69b5844e1ffbdac294#code
  proxy_of: '0x00000000a19d9c69dd804b69b5844e1ffbdac294'
  copies: 4
  family: 7b84258196ac98895ff591c70e2a0504
  upgradeable: 'yes'
  admin: '0xfac592e1cd63a9423a2e769764335bb2f59e9b0a'
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d: 1
impact: liveness
action: Tell holders that once their accounts take real code, signed permits and transfers fail and they must call
  approve or transfer.
evidence_level: source
checks:
- id: permit-sig
  source: '0x00000000a19d9c69dd804b69b5844e1ffbdac294'
  file: contracts/EIP2612.sol
  line: 81
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == owner,
  says: permit requires the signature to recover to the token owner named in the call
  for:
  - action
  - evidence-1
  - justification
  - what
- id: permit-act
  source: '0x00000000a19d9c69dd804b69b5844e1ffbdac294'
  file: contracts/EIP2612.sol
  line: 85
  has: _approve(owner, spender, value);
  says: a valid permit sets the spender's allowance
  for:
  - what
- id: twa-sig
  source: '0x00000000a19d9c69dd804b69b5844e1ffbdac294'
  file: contracts/EIP3009.sol
  line: 112
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: transferWithAuthorization requires the signature to recover to the sender of the tokens
  for:
  - action
  - evidence-1
  - justification
  - what
- id: twa-act
  source: '0x00000000a19d9c69dd804b69b5844e1ffbdac294'
  file: contracts/EIP3009.sol
  line: 117
  has: _transfer(from, to, value);
  says: a valid authorization moves the sender's tokens
  for:
  - what
- id: rwa-sig
  source: '0x00000000a19d9c69dd804b69b5844e1ffbdac294'
  file: contracts/EIP3009.sol
  line: 158
  has: EIP712.recover(DOMAIN_SEPARATOR, v, r, s, data) == from,
  says: receiveWithAuthorization requires the signature to recover to the sender of the tokens
  for:
  - evidence-1
- id: recover
  source: '0x00000000a19d9c69dd804b69b5844e1ffbdac294'
  file: contracts/util/ECRecover.sol
  lines:
  - 70
  - 71
  has: 'address signer = ecrecover(digest, v, r, s); require(signer != address(0), "ECRecover: invalid signature");'
  says: the signer comes from the ecrecover precompile, and an empty answer reverts
  for:
  - what
- id: approve
  source: '0x00000000a19d9c69dd804b69b5844e1ffbdac294'
  file: contracts/base/BaseFiatToken.sol
  lines:
  - 228
  - 239
  has: _approve(msg.sender, spender, value);
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: transfer
  source: '0x00000000a19d9c69dd804b69b5844e1ffbdac294'
  file: contracts/base/BaseFiatToken.sol
  lines:
  - 294
  - 305
  has: _transfer(msg.sender, to, value);
  says: transfer moves the caller's own tokens with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: balances
  source: '0x00000000a19d9c69dd804b69b5844e1ffbdac294'
  file: contracts/base/BaseFiatToken.sol
  lines:
  - 325
  - 326
  has: balances[from] = balances[from] - value;
  says: the tokens moved are the holder's own balance
  for:
  - whose
- id: no1271
  selector: '0x00000000a19d9c69dd804b69b5844e1ffbdac294'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code neither offers nor asks ERC-1271, so a holder with real code has no signed path left
  for:
  - what
- id: paused
  call: '0x000000007393154cc8d3fb801776645d033f534e'
  fn: paused()(bool)
  is: false
  says: the token is not paused, so the signed and direct calls are open at the block
  for:
  - what
- id: owner
  call: '0x000000007393154cc8d3fb801776645d033f534e'
  fn: owner()(address)
  is: '0xfac592e1cd63a9423a2e769764335bb2f59e9b0a'
  says: the token has a non-zero owner at the block, who can pause, mint and upgrade it
  for:
  - what
- id: supply
  call: '0x000000007393154cc8d3fb801776645d033f534e'
  fn: totalSupply()(uint256)
  is: 0
  says: no tokens exist at the block, so no holder has a balance yet
  for:
  - what
- id: mint-owner
  source: '0x00000000a19d9c69dd804b69b5844e1ffbdac294'
  file: contracts/base/BaseFiatToken.sol
  line: 119
  has: 'require(minters[msg.sender] || msg.sender == owner(), "FiatToken: caller is not a minter or owner");'
  says: mint accepts the owner as well as the configured minters
  for:
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-00000000, the row's refuter
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-82, the reader who settled the row
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: A fiat token whose permit and signed transfers accept only the holder''s own ECDSA signature,
    with approve and transfer open by direct call. No tokens yet at the block; the owner can mint. Re-rated from
    LOW to INFORMATIONAL (PQ-19), a migration notice. The refuter agreed after two reads; no correction by the reader.'
- who: "reader-82"
  date: 2026-12-12
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit and authorizations act only on the holder's ECDSA signature (permit-sig, twa-sig, recover); approve and transfer are direct (approve, transfer); no supply, owner mints"
  claims: "1b6f00f1cb46c92d0efa70741bc14fa453e5855b96a3a11ddda212271945e7b0"
related: []
---

## What happens

It approves a spender or moves tokens on an ECDSA signature that recovers to the holder. Once a holder's account takes real code, these signed calls fail; an EIP-7702 delegation still works. The holder can still call approve and transfer. It is not paused and has no tokens yet; its owner can mint.

## Evidence

- [permit and transferWithAuthorization](https://etherscan.io/address/0x00000000a19d9c69dd804b69b5844e1ffbdac294#code) act only if the signature recovers to the holder.
- [approve and transfer](https://etherscan.io/address/0x00000000a19d9c69dd804b69b5844e1ffbdac294#code) act for the caller and take no signature.

## Reviewer notes

### Mechanism

The proxy runs FiatToken. permit (FiatToken.sol 231-241) calls _permit (EIP2612.sol 61-86), which requires EIP712.recover(...) == owner (line 81) and then approves (line 85). transferWithAuthorization and receiveWithAuthorization (FiatToken.sol 140-200) call EIP3009 helpers that require the recovered address to equal from (EIP3009.sol lines 112 and 158) and then transfer (lines 117 and 163); cancelAuthorization requires it to equal the authorizer (line 189). EIP712.recover calls ECRecover.recover, which calls the ecrecover builtin with all remaining gas (ECRecover.sol line 70) and reverts on a zero result. There is no ERC-1271 path. Under EIP-8151 a holder whose account has real code no longer recovers, so these four calls revert for it. approve and transfer (BaseFiatToken.sol 228-239 and 294-305) act for msg.sender and need no signature. Guards on the signed path: whenNotPaused (owner can pause and unpause, FiatToken.sol 296-301), notBlacklisted on the parties (blacklister sets it), deadlines and nonces. At the block, read through the proxy: paused() is false, totalSupply() is 0 and owner() is 0xfac592e1cd63a9423a2e769764335bb2f59e9b0a. The signed calls are open but nobody holds a balance yet; the owner can mint (onlyMinters admits it, BaseFiatToken.sol 119) up to maxSupply, which it can raise with updateMaxSupply (line 465).

### Checks

- Header facts: this address alone, at block 26,438,999; 4 addresses run this code.
- Ruled out: a fixed gas amount: the recovery is the ecrecover builtin, which forwards all gas (ECRecover.sol line 70).
- Ruled out: a signature another party relies on later: a payee holding a transfer authorization can be undone by the signer without migrating, by cancelAuthorization (EIP3009.sol line 189) or by moving the balance with transfer, so migrating adds nothing.
- Ruled out: cancelAuthorization has no direct-call twin, but an authorization from a holder with real code cannot be used either, so nothing is lost.
- Ruled out: a team name: the proxy's source header names Project 3AM as developer of some linked contracts, which does not show who issues this token; project left out.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-12: reviewed again and rewritten from checks that were re-run.

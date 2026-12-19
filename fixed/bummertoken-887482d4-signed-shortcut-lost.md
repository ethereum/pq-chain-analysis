---
id: bummertoken-887482d4-signed-shortcut-lost
format: 2
title: BummerToken holders whose accounts take real code lose permit
status: confirmed
severity: INFORMATIONAL
justification: A holder loses only the signed way, and only by moving its account to real code; a direct approve
  still works.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  name: BummerToken
  code: verified
  code_url: https://etherscan.io/address/0x887482d43792330bf42c20154d11b0c308afb4bc#code
  copies: 2
  family: ef67affcaadb523605c54a1c09f222e9
  upgradeable: 'no'
  admin: '0x364a0fc1da103b01759a9b1e72821ff20fe6ccae'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
action: Tell holders whose accounts take real code to call approve directly, since their permit signatures stop
  working.
evidence_level: source
checks:
- id: code
  code: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  is: contract
  bytes: 24556
  says: the address holds 24,556 bytes of its own runtime code
  for:
  - notes
- id: impl-slot
  storage: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  slot: '0x360894a13ba1a3210667c828492db98dca3e2076cc3735a920a3ca505d382bbc'
  is: '0x0'
  says: the EIP-1967 implementation slot is empty, so the address is not a proxy
  for:
  - notes
- id: name
  call: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  fn: name()(string)
  is: BummerToken
  says: the token answers name() as BummerToken
  for:
  - evidence-3
  - name
  - what
- id: supply
  call: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  fn: totalSupply()(uint256)
  is: '500000000000000000000000'
  says: 500,000 tokens exist at the block
  for:
  - evidence-3
  - what
- id: transfers-off
  call: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  fn: transfersEnabled()(bool)
  is: false
  says: transfers are switched off at the block
  for:
  - evidence-3
  - what
- id: can-transfer
  source: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  file: src/contracts/SummerToken.sol
  lines:
  - 442
  - 448
  has: if (whitelistedAddresses[from] || whitelistedAddresses[to]) return true;
  says: while transfers are off, a transfer needs a whitelisted account on one side
  for:
  - what
- id: enable
  source: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  file: src/contracts/SummerToken.sol
  line: 279
  has: function enableTransfers() external onlyGovernor {
  says: only a governor can switch transfers on
  for:
  - notes
- id: permit-sel
  selector: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)
  says: the code has the EIP-2612 permit entry
  for:
  - action
  - evidence-1
  - what
- id: approve-sel
  selector: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  fn: approve(address,uint256)
  says: the code has a direct approve entry
  for:
  - evidence-2
  - what
- id: permit-body
  source: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 44
  has: function permit(
  says: permit is defined here
  for:
  - evidence-1
- id: recover
  source: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 61
  has: address signer = ECDSA.recover(hash, v, r, s);
  says: permit recovers the signer with ECDSA
  for:
  - action
  - evidence-1
  - justification
  - what
- id: match
  source: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  file: '@openzeppelin/contracts/token/ERC20/extensions/ERC20Permit.sol'
  line: 62
  has: if (signer != owner) {
  says: the recovered address must equal the holder named in the call
  for:
  - evidence-1
  - what
- id: zero-check
  source: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  lines:
  - 148
  - 150
  has: if (signer == address(0)) {
  says: a recovery that returns no address is an error, not a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: throws
  source: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  file: '@openzeppelin/contracts/utils/cryptography/ECDSA.sol'
  line: 173
  has: revert ECDSAInvalidSignature();
  says: that error reverts the call that used the signature
  for:
  - evidence-1
  - what
- id: approve-body
  source: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 127
  has: function approve(address spender, uint256 value) public virtual returns (bool) {
  says: approve sets the caller's own allowance with no signature
  for:
  - action
  - evidence-2
  - justification
  - what
- id: no-1271
  selector: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  fn: isValidSignature(bytes32,bytes)
  absent: true
  says: the code has no ERC-1271 isValidSignature entry
  for:
  - what
- id: no-1271-legacy
  selector: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  fn: isValidSignature(bytes,bytes)
  absent: true
  says: the code has no legacy isValidSignature entry
  for:
  - what
- id: permit-ok
  call: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x72d4E370306cBb209242b915a6c6B984f36153D0'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 9999999999
  - 27
  - '0x8d9d03539782d8a6b9f709217bf791f2388c7ea6044849bde9510584eff14a7b'
  - '0x0354d7b549e9dcd1b9922ba9307110b4f45ebbabcf5b41b365e76b94ea6c8cc4'
  from: '0x72d4E370306cBb209242b915a6c6B984f36153D0'
  is: 0x
  says: a permit signed by an account with no code is accepted at the block
  for:
  - evidence-2
  - what
- id: permit-wrong-owner
  call: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  fn: permit(address,address,uint256,uint256,uint8,bytes32,bytes32)()
  args:
  - '0x000000000000000000000000000000000000dEaD'
  - '0x000000000000000000000000000000000000dEaD'
  - 1000000
  - 9999999999
  - 27
  - '0x8d9d03539782d8a6b9f709217bf791f2388c7ea6044849bde9510584eff14a7b'
  - '0x0354d7b549e9dcd1b9922ba9307110b4f45ebbabcf5b41b365e76b94ea6c8cc4'
  reverts_with: '0x4b800e46'
  says: the same signature naming another owner is refused as a mismatched signer
  for:
  - notes
- id: delegate-direct
  call: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  fn: delegate(address)
  args:
  - '0x1111111111111111111111111111111111111111'
  from: '0x1111111111111111111111111111111111111111'
  reverts_with: '0x8a916e24'
  says: the direct delegate call reverts on this chain, which is not the hub chain
  for:
  - notes
- id: delegate-by-sig
  source: '0x887482d43792330bf42c20154d11b0c308afb4bc'
  file: '@openzeppelin/contracts/governance/utils/Votes.sol'
  line: 153
  has: address signer = ECDSA.recover(
  says: delegateBySig recovers its signer with ECDSA as well
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-batch-2rows, the row's refuter
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-89, the reader who settled the row
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: The deployment answers name() and symbol() as BummerToken and BUMMER, though the verified source
    is SummerToken code, and its EIP-2612 permit recovers the signer with ECDSA and treats an empty recovery as
    an error, with no ERC-1271 path, while approve acts for the caller. A holder whose account takes real code loses
    the signed approval and an EIP-7702 delegation keeps it: a migration notice, INFORMATIONAL under PQ-19. The
    card states that transfers are switched off at the block and that delegateBySig has no direct twin on this chain,
    and it carries the dossier''s own 90-day read rather than the study''s row figure. The refuter agreed on every
    part and the filing check accepted the card.'
- who: "reader-89"
  date: 2026-12-14
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Permit is ECDSA-only with neither ERC-1271 selector in the code, an EOA permit is accepted at the block, and approve sets the caller's allowance by a direct call."
  claims: "1872d2f2f1d8bfbd362b62a43bff21a3640ebe5a48c65b95dcad85648217e8ec"
related: []
---

## What happens

500,000 BummerToken tokens exist at the block and transfers are off: a transfer needs a whitelisted account on one side. A holder approves a spender with an ECDSA-signed permit or a direct approve call. A holder whose account takes real code loses permit; an EIP-7702 delegation keeps working.

## Evidence

- [permit](https://etherscan.io/address/0x887482d43792330bf42c20154d11b0c308afb4bc#code) recovers the signer with ECDSA, treats a recovery that returns no address as an error, and requires the recovered address to be the holder named in the call.
- [approve](https://etherscan.io/address/0x887482d43792330bf42c20154d11b0c308afb4bc#code) sets the caller's own allowance with no signature, and a permit signed by an account with no code is accepted at the block.
- [The token](https://etherscan.io/address/0x887482d43792330bf42c20154d11b0c308afb4bc#code) reports 500,000 tokens in supply, answers name() as BummerToken, and has transfers switched off at the block.

## Reviewer notes

### Mechanism

permit (ERC20Permit.sol lines 44-67) builds the EIP-2612 digest from the owner, spender, value, the owner's nonce and the deadline, recovers the signer with ECDSA.recover (line 61) and reverts ERC2612InvalidSigner unless the recovered address equals the owner argument (line 62); then it sets the allowance (line 66). ECDSA.tryRecover calls the ecrecover builtin (ECDSA.sol line 148) and returns InvalidSignature when the result is the zero address (lines 149-150), which _throwError turns into a revert (line 173): a recovery that returns nothing fails the permit instead of matching anyone. The permit path never asks the holder's account: neither isValidSignature selector is in the runtime code. approve (ERC20.sol line 127) sets the caller's own allowance. The token also inherits Votes.delegateBySig (Votes.sol lines 142-161), which recovers with ECDSA too, but the direct delegate (SummerToken.sol line 312) reverts NotHubChain on this chain because hubChainId is 8453, so delegation has no direct twin here and this card is about permit. Transfers are gated by _canTransfer (SummerToken.sol lines 435-449): with transfersEnabled false a transfer needs a whitelisted side, and only a governor can call enableTransfers (line 279). The verified source names the contract SummerToken; the token answers name() as BummerToken.

### Checks

- Header facts: this address alone, at block 26,438,999; 2 addresses run this code.
- Ruled out: An ERC-1271 path: neither isValidSignature selector is in the runtime code, so a holder whose account takes real code is never asked another way.
- Ruled out: A signature another party already holds and acts on: the permit is checked in the same call that uses it, so this is not a voucher or a channel state.
- Ruled out: A closed or dormant path: a permit signed by an account with no code is accepted at the block, and permit reads no pause flag; transfers being off does not stop permit from setting an allowance.
- Ruled out: A fixed gas amount: the recovery is the ECDSA library's own ecrecover builtin, not a low-level call given a constant amount of gas, and the study's replay record holds no run of this address.
- Ruled out: A proxy or an unused implementation: the address holds 24,556 bytes of its own code and the EIP-1967 implementation slot is empty.
- Ruled out: The other signed function: delegateBySig also recovers with ECDSA, but the direct delegate call reverts NotHubChain on this chain, so it is not a signed shortcut beside a direct call; this card does not claim it.
- Ruled out: The name: the verified source's contract is SummerToken, while the token answers name() as BummerToken; the card states both and the header carries the on-chain name.
- Ruled out: Another address running this code: two addresses run it; this card's facts, state and checks are this address's own.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-14: reviewed again and rewritten from checks that were re-run.

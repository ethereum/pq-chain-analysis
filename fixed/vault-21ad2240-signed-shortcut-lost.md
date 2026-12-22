---
id: vault-21ad2240-signed-shortcut-lost
format: 2
title: Onrail test vault permits and gasless commands stop for real-code accounts
status: confirmed
severity: INFORMATIONAL
justification: Only the signed shortcut is lost for an account that takes real code; direct calls still do the same.
category: migration-notice
pattern: PQ-19
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x21ad2240a4f8e5ca93ee0783dce1cfc8e7d01abd'
  name: Vault
  project: onrail
  code: verified
  code_url: https://etherscan.io/address/0xc4a386a0fc1910d60a5283001b6c94efc20e229c#code
  proxy_of: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  copies: 1
  upgradeable: 'yes'
  admin: '0x2318607c05c87ad7aa14dca14a819af7de88c911'
value:
  usd: 0
  basis: held
activity: {}
impact: liveness
action: Tell LP holders whose accounts take real code to use approve() and direct commands instead of permits or
  gasless signatures.
evidence_level: source
checks:
- id: name
  call: '0x21ad2240a4f8e5ca93ee0783dce1cfc8e7d01abd'
  fn: name()(string)
  is: TEST LP
  says: the proxy is initialized as the TEST LP vault
  for:
  - what
- id: supply
  call: '0x21ad2240a4f8e5ca93ee0783dce1cfc8e7d01abd'
  fn: totalSupply()(uint256)
  is: '0'
  says: no LP tokens exist at the block
  for:
  - what
- id: assets
  call: '0x21ad2240a4f8e5ca93ee0783dce1cfc8e7d01abd'
  fn: totalAssets()(uint256)
  is: '0'
  says: the vault holds no assets at the block
  for:
  - what
- id: team
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/utils/Signature.sol
  line: 17
  has: 'Licensor:       Onrail Inc.'
  says: the verified source names Onrail Inc. as its licensor
  for:
  - project
  - what
- id: ecrecover
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/utils/Signature.sol
  line: 63
  has: signer = ecrecover(msgHash, v, r, s);
  says: signatures are recovered with the ecrecover precompile only
  for:
  - what
- id: permit-recover
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/vault/LpToken.sol
  line: 287
  has: address signer = Signature.checkDeadlineAndRecoverSignerOrZero(deadline, hash, v, r, s);
  says: _permit recovers the signer of the permit hash with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: permit-match
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/vault/LpToken.sol
  lines:
  - 288
  - 291
  has: Signature.checkSigner(signer, owner);
  says: the recovered signer must equal the owner before the allowance is set
  for:
  - evidence-1
  - justification
  - what
- id: direct-approve
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/Vault.sol
  line: 101
  has: _approve(msg.sender, spender, amount);
  says: approve() sets the caller's allowance without a signature
  for:
  - action
  - evidence-1
  - justification
  - what
- id: gasless-recover
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/common/Gasless.sol
  line: 65
  has: (msgSender, offset) = _parseCheckRecoverSigner(_gaslessDomainSeparator, data, offset);
  says: a gasless message runs its commands as the ECDSA-recovered signer
  for:
  - evidence-2
  - justification
  - what
- id: gasless-direct
  source: '0xc4a386a0fc1910d60a5283001b6c94efc20e229c'
  file: project/contracts/common/Gasless.sol
  line: 75
  has: msgSender = msg.sender;
  says: with the gasless flag off the commands run as the caller
  for:
  - action
  - evidence-2
  - justification
  - what
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-21ad2240-s, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-28, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'kept: Kept as a migration notice (INFORMATIONAL, PQ-19). The Onrail Vault proxy (''TEST LP'') checks its
    LP permit and gasless signed commands with ecrecover only, with no ERC-1271 path; approve() and the same commands
    sent directly still work. No LP tokens and no USDC at the block, so whose is empty. The priority-signer path
    is the separate rotate row. The refuter agreed, with no objections.'
- who: "reader-28"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: permit requires ecrecover signer == owner (LpToken.sol:287-288) and gasless dispatch acts as the recovered signer (Gasless.sol:65); approve() and unflagged exec768 remain direct"
  claims: "efe14567687c1a147ab1be487fc93bba56682c0e7faea906ed6fb8f54b178994"
related: []
---

## What happens

This Onrail vault (TEST LP) lets a holder approve LP tokens by ECDSA permit and send commands by signed gasless message. An account that takes real code loses both; approve() and direct commands still work, as does an EIP-7702 delegation. It has issued no LP tokens and holds no assets.

## Evidence

- [permit](https://etherscan.io/address/0xc4a386a0fc1910d60a5283001b6c94efc20e229c#code) requires the ECDSA-recovered signer to equal the owner; approve() needs no signature.
- [Gasless dispatch](https://etherscan.io/address/0xc4a386a0fc1910d60a5283001b6c94efc20e229c#code) acts as the ECDSA-recovered signer, or as the caller when the gasless flag is off.

## Reviewer notes

### Mechanism

The proxy delegates to Vault 0xc4a386a0. permit() (Vault.sol 144-155) and the LP_PERMIT command (Dispatcher.sol 143) call _permit (LpToken.sol 269-292): it builds the EIP-712 permit hash, recovers the signer with the ecrecover builtin (Signature.sol 63, all gas forwarded) and requires it to equal the owner, then approves. approve() (Vault.sol 99-103) sets the allowance for msg.sender with no signature. exec768 runs _dispatch (Dispatcher.sol 61), which first calls _dispatchGasless (Gasless.sol 60-80): with the gasless flag set it recovers an EIP-191 signer over the rest of the calldata, checks its gasless nonce, and runs every command as that signer; with the flag off it runs them as msg.sender. Under EIP-8151 a signer whose account has real code recovers nothing, so its permits fail and its gasless messages revert on the zero-address check; it keeps approve() and exec768 sent from its own account.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path: _permit and the gasless check compare only the ecrecover result (Signature.sol 55-64, 79-81).
- Ruled out: a fixed gas amount: the recovery is Solidity's ecrecover builtin, which forwards all gas (Signature.sol 63).
- Ruled out: the USDC permit in requestDeposit and REQUEST_DEPOSIT_WITH_PERMIT: that signature is checked by the USDC contract, and the vault ignores a failed permit (Management.sol 100-113).
- Ruled out: the priority-signer check of REQUEST_REDEMPTION_BUCKET: a separate row covers it.
- Ruled out: an unused implementation: this address is the initialized proxy; name() answers TEST LP at the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

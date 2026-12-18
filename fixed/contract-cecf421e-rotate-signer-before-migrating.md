---
id: contract-cecf421e-rotate-signer-before-migrating
format: 2
title: Stake manager's sign account must rotate before its address takes real code
status: candidate
severity: INFORMATIONAL
justification: Works until the sign account takes real code; the owner can replace that account first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xcecf421eae09bda40bf51c89c54d9e6e2057906f'
  code: bytecode
  code_url: https://etherscan.io/address/0xcecf421eae09bda40bf51c89c54d9e6e2057906f#code
  proxy_of: '0xa655589ac2c31c8f088b3e462dbfe1a6ce92bf8e'
  copies: 1
  upgradeable: 'yes'
  admin: '0xb7167860b30a62577d5b9ac5baa153aa45bea403'
value:
  usd: 15
  basis: held
activity: {}
impact: liveness
action: Replace the sign account with setSignAccount before that account's address takes real code.
evidence_level: bytecode
checks:
- id: recover
  bytecode: '0xa655589ac2c31c8f088b3e462dbfe1a6ce92bf8e'
  has: 60019060a0016020604051602081039080840390855afa
  says: the code calls the ecrecover precompile 0x01 with all remaining gas
  for:
  - evidence-1
  - what
- id: signer-load
  bytecode: '0xa655589ac2c31c8f088b3e462dbfe1a6ce92bf8e'
  has: 5b60008054600160401b90046001600160a01b0316
  says: the signature routine loads the sign account from bits 64 to 223 of slot 0
  for:
  - evidence-1
  - justification
  - what
- id: compare
  bytecode: '0xa655589ac2c31c8f088b3e462dbfe1a6ce92bf8e'
  has: 5b9050816001600160a01b0316816001600160a01b031614612def5760405163e2b7d4b7
  says: the recovered address must equal the sign account, else the call reverts with 0xe2b7d4b7
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0xa655589ac2c31c8f088b3e462dbfe1a6ce92bf8e'
  has: 1626ba7e
  absent: true
  says: the code never asks a signer through ERC-1271
  for:
  - evidence-1
  - what
- id: transfer
  bytecode: '0xa655589ac2c31c8f088b3e462dbfe1a6ce92bf8e'
  has: 63a9059cbb
  says: the code sends tokens out with ERC-20 transfer
  for:
  - what
- id: set-selector
  selector: '0xa655589ac2c31c8f088b3e462dbfe1a6ce92bf8e'
  fn: setSignAccount(address)
  says: the code has setSignAccount
  for:
  - action
  - evidence-2
- id: setter
  bytecode: '0xa655589ac2c31c8f088b3e462dbfe1a6ce92bf8e'
  has: 5b6000805468010000000000000000600160e01b031916600160401b6001600160a01b0385811691820292
  says: setSignAccount writes the new account into bits 64 to 223 of slot 0
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner-only
  bytecode: '0xa655589ac2c31c8f088b3e462dbfe1a6ce92bf8e'
  has: 5b336126ea7f9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300546001600160a01b031690565b6001600160a01b031614
  says: the owner check compares the caller with the owner in the OpenZeppelin Ownable slot
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-slot
  storage: '0xcecf421eae09bda40bf51c89c54d9e6e2057906f'
  slot: '0x0'
  is: '0x00000000c65c46eddb7e4ac3dbdc2ab61ecad431db24555d0000000500000065'
  says: the proxy's stored sign account is 0xc65c46eddb7e4ac3dbdc2ab61ecad431db24555d
  for:
  - what
- id: signer-call
  call: '0xcecf421eae09bda40bf51c89c54d9e6e2057906f'
  data: '0x601a992d'
  is: '0x000000000000000000000000c65c46eddb7e4ac3dbdc2ab61ecad431db24555d'
  says: signAccount() returns 0xc65c46eddb7e4ac3dbdc2ab61ecad431db24555d
  for:
  - notes
- id: signer-eoa
  code: '0xc65c46eddb7e4ac3dbdc2ab61ecad431db24555d'
  is: empty
  says: the sign account has no code yet
  for:
  - what
- id: signer-nonce
  nonce: '0xc65c46eddb7e4ac3dbdc2ab61ecad431db24555d'
  is: 0
  says: the sign account has never sent a transaction; it is presumed live
  for:
  - notes
- id: owner
  storage: '0xcecf421eae09bda40bf51c89c54d9e6e2057906f'
  slot: '0x9016d09d72d40fdae2fd8ceac6b6234c7706214fd39c1cd1e609a0528c199300'
  is: '0x000000000000000000000000bffece1bc6a9e2a3b92450f71c11d9de316080a1'
  says: the proxy's owner is 0xbffece1bc6a9e2a3b92450f71c11d9de316080a1
  for:
  - action
  - evidence-2
  - justification
- id: owner-eoa
  code: '0xbffece1bc6a9e2a3b92450f71c11d9de316080a1'
  is: empty
  says: the owner is an account without code
  for:
  - action
  - evidence-2
- id: owner-nonce
  nonce: '0xbffece1bc6a9e2a3b92450f71c11d9de316080a1'
  min: 6
  says: the owner has sent transactions
  for:
  - notes
- id: admin-owner
  call: '0xb7167860b30a62577d5b9ac5baa153aa45bea403'
  fn: owner()(address)
  is: '0xbffece1bc6a9e2a3b92450f71c11d9de316080a1'
  says: the same account owns the ProxyAdmin that can upgrade the proxy
  for:
  - notes
- id: domain
  call: '0xcecf421eae09bda40bf51c89c54d9e6e2057906f'
  fn: eip712Domain()(bytes1,string,string,uint256,address,bytes32,uint256[])
  is:
  - '0x0f'
  - WeFiStakeManager
  - '1'
  - 1
  - '0xcecf421eae09bda40bf51c89c54d9e6e2057906f'
  - '0x0000000000000000000000000000000000000000000000000000000000000000'
  - []
  says: the proxy's EIP-712 domain is named WeFiStakeManager
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r46-cecf421e, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-46, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: WeFiStakeManager proxy (copy in use of 0xa655589a, unverified): signed transfers need the stored
    sign account''s ECDSA signature; the owner can replace it with setSignAccount. PQ-17 migration notice, INFORMATIONAL
    from LOW; bytecode, candidate. Refuter agrees.'
- who: "reader-46"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: bytecode compares ecrecover with slot 0 sign account, no 1271; setSignAccount owner-only; proxy of 0xa655589a"
  claims: "7cafe0268eab24c959fc6dcd41a1b78212d86a86e6b0d3cc259b473a753618a0"
related: []
---

## What happens

User calls that send tokens out of this proxy need an ECDSA signature from a stored sign account, which the owner sets. If that account's address takes real code, its signatures stop counting and those calls fail; an EIP-7702 delegation keeps working.

## Evidence

- The [code behind the proxy](https://etherscan.io/address/0xa655589ac2c31c8f088b3e462dbfe1a6ce92bf8e#code) recovers the signer with ECDSA, compares it with the stored sign account and has no ERC-1271 check.
- The [proxy](https://etherscan.io/address/0xcecf421eae09bda40bf51c89c54d9e6e2057906f) lets its owner, an account without code, replace the sign account with setSignAccount.

## Reviewer notes

### Mechanism

Unverified implementation 0xa655589a, read from bytecode. An internal routine at 0x2d4b loads the sign account from slot 0 (bits 64-223), builds the EIP-712 digest, recovers with OpenZeppelin ECDSA (STATICCALL to 0x01 with all gas at 0x3738, s-value bound at 0x36bf) and reverts with 0xe2b7d4b7 unless the recovered address equals the sign account (0x2dbf). Its only call site is 0x1681; a static reachability pass over the dispatcher reaches it from selectors 0x0846ca21, 0x8eb708d7, 0xb45a09dd and 0xf64b38fc; the first three also reach balanceOf and transfer (0xa9059cbb), 0xf64b38fc reaches transferFrom. setSignAccount (0x73d2dc4b) runs onlyOwner (OZ OwnableUpgradeable slot 0x9016...9300 against CALLER, 0x26b8), refuses zero or the current value, and writes the new account into slot 0 (0x0fa0). At the block the sign account is 0xc65c46ed (no code, nonce 0, presumed live) and the owner is EOA 0xbffece1b, which also owns the ProxyAdmin 0xb7167860. The EIP-712 domain name is WeFiStakeManager.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 path for a sign account with code: the bytecode holds neither 0x1626ba7e nor 0x20c13b0b.
- Ruled out: a fixed gas amount: the recovery STATICCALL forwards GAS (0x3737-0x3738).
- Ruled out: an unused address: the proxy is initialized (owner, sign account and domain set at the block) and holds 15 USDT; its implementation 0xa655589a was removed as unused on its own.
- Ruled out: a key-only direct call by the sign account doing the same act: the signed functions require msg.sender to equal a user argument, and the sign account is a separate key, so this is not a signed shortcut.

### Questions

- Which team runs this proxy? Only the EIP-712 domain name WeFiStakeManager is on chain; no verified source or team page names a project.
- Who holds the sign account key 0xc65c46ed (the team's backend or another service)?
- Whose are the tokens it holds (user stakes or the operator's)? The recipients of the signed transfers are not established from bytecode.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.

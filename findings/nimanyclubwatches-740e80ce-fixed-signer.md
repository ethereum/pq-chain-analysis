---
id: nimanyclubwatches-740e80ce-fixed-signer
format: 2
title: 'Watch NFT holders lose their gold claim if a fixed signer takes real code'
status: confirmed
severity: INFORMATIONAL
justification: 'Holders need the fixed signer to claim or exchange; they can''t make it vouch, and no function replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x740e80ce6e3956733bc9833a74233c8fdd36f761'
  name: NIMANYClubWatches
  code: verified
  code_url: https://etherscan.io/address/0x740e80ce6e3956733bc9833a74233c8fdd36f761#code
  copies: 1
  upgradeable: 'no'
  admin: '0xbad1791677ce5f2de6fc85781adca37d57ee6757'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 2
impact: liveness
unfixed: third-party
action: 'Let holders claim and exchange, or deploy a contract with a new signer, before the signer''s account takes real code.'
evidence_level: source
checks:
- id: recover
  source: '0x740e80ce6e3956733bc9833a74233c8fdd36f761'
  file: contracts/NIMANYClubWatches.sol
  line: 137
  has: address recoveredAddress = ethSignedMessageHash.recover(signature);
  says: claimGold recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x740e80ce6e3956733bc9833a74233c8fdd36f761'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x740e80ce6e3956733bc9833a74233c8fdd36f761'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x740e80ce6e3956733bc9833a74233c8fdd36f761'
  file: contracts/NIMANYClubWatches.sol
  line: 138
  has: require(recoveredAddress == signerAddress, 'Bad signature');
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x740e80ce6e3956733bc9833a74233c8fdd36f761'
  file: contracts/NIMANYClubWatches.sol
  line: 82
  has: address public constant signerAddress = 0x7d1c1c1Fb80897fa9e08703faedBF8A6A25582f8;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer
  call: '0x740e80ce6e3956733bc9833a74233c8fdd36f761'
  fn: signerAddress()(address)
  is: '0x7d1c1c1fb80897fa9e08703faedbf8a6a25582f8'
  says: A signer fixed at deployment is 0x7d1c1c1fb80897fa9e08703faedbf8a6a25582f8 at the block
  for:
  - action
  - evidence-3
  - justification
  - what
- id: signer-code
  code: '0x7d1c1c1fb80897fa9e08703faedbf8a6a25582f8'
  is: empty
  says: 'the signer''s account has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x740e80ce6e3956733bc9833a74233c8fdd36f761'
  file: 'contracts/NIMANYClubWatches.sol'
  lines: [127, 133]
  has: '"claiming physical"'
  says: 'the signed message names the caller, so the holder sends the claim'
  for:
  - what
  - justification
  - notes
- id: claimed
  source: '0x740e80ce6e3956733bc9833a74233c8fdd36f761'
  file: 'contracts/NIMANYClubWatches.sol'
  line: 140
  has: 'claimedGold[tokenId] = true;'
  says: 'a passing call marks the token''s gold as claimed'
  for:
  - what
  - evidence-1
- id: exchange
  source: '0x740e80ce6e3956733bc9833a74233c8fdd36f761'
  file: 'contracts/NIMANYClubWatches.sol'
  line: 198
  has: 'require(recoveredAddress == signerAddress, ''Bad signature'');'
  says: 'burnAndExchange needs the same signer'
  for:
  - what
  - evidence-1
- id: sale-state
  call: '0x740e80ce6e3956733bc9833a74233c8fdd36f761'
  fn: 'saleState()(uint256)'
  is: '2'
  says: 'the sale is in its public state, which needs no signature'
  for:
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: HIGH
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimGold and burnAndExchange bind msg.sender and need a signer no function writes; NFT holders lose both calls"
  claims: "2abe71035b3df930d568ccf73607e8d6822f69221e60fe9f5f8c0f4ec461cda9"
related: []
---

## What happens

Holders of these watch NFTs claim the physical gold piece, or burn tokens for another one, only with a signature of a key fixed in the code. If that key's account takes real code, both calls fail and holders keep only the NFT. Holders send the calls themselves and can't make the key vouch.

## Evidence

- [claimGold](https://etherscan.io/address/0x740e80ce6e3956733bc9833a74233c8fdd36f761#code) records a physical claim, and burnAndExchange swaps tokens, only when the ECDSA signature recovers to the fixed signer.
- The signer is written [in the code](https://etherscan.io/address/0x740e80ce6e3956733bc9833a74233c8fdd36f761#code) at deployment; no function writes it afterwards, and the code never asks that account.
- The signer at the block is [0x7d1c…82f8](https://etherscan.io/address/0x7d1c1c1fb80897fa9e08703faedbf8a6a25582f8), an account without code.

## Reviewer notes

### Mechanism

claimGold (contracts/NIMANYClubWatches.sol 126-141) hashes msg.sender, the token id and "claiming physical", recovers the signer with ECDSA (137), requires signerAddress (138) and marks the token's gold as claimed. burnAndExchange (181-220) checks a signature over msg.sender and the token ids the same way (197-198), then burns them and mints one new token. mint needs the signature only in the early sale, which is over (saleState is 2). signerAddress is set once in its declaration and no function writes it. Under EIP-8151 ecrecover returns nothing for an account with real code, so both revert; an EIP-7702 delegation still recovers. The holder sends the call and the contract never calls the signer, so its code cannot run first and vouch: third-party. The gold itself changes hands outside the contract; whether open claims remain is not read here.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party: holders lose and cannot make the key vouch, and no direct call replaces it.

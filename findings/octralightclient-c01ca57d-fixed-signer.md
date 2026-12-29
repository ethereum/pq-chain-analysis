---
id: octralightclient-c01ca57d-fixed-signer
format: 2
title: "OCT on its way to Ethereum is stuck if the one validator takes real code"
status: confirmed
severity: HIGH
justification: "OCT sent to Ethereum is minted only on this key's signed header; only a new bridge by the admin prevents a loss."
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  name: OctraLightClient
  code: verified
  code_url: https://etherscan.io/address/0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 552
impact: funds-locked
unfixed: third-party
action: "Deploy a new light client and bridge with another validator key, and grant that bridge the mint role, before the validator's account moves."
evidence_level: source
checks:
- id: held-eth
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getEthBalance(address)(uint256)
  args: ['0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d']
  is: '0'
  says: "the ETH the contract holds at the block: none"
  for: [notes]
- id: received
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/118ace45042b21fd0e748db4dd0ded719c92117c/holdings/README.md'
  says: "every token this address ever received, and what it held of each at the block: it never received one"
  for: [notes]
- id: recover
  source: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  file: src/OctraLightClient.sol
  line: 138
  has: address signer = ecrecover(headerId, v, r, s);
  says: each header signature is recovered with ecrecover
  for:
  - evidence-1
  - justification
  - what
- id: member
  source: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  file: src/OctraLightClient.sol
  lines:
  - 139
  - 140
  has: if (!isValidator[signer]) revert UnknownSigner();
  says: a zero recovery reverts and the recovered address must be a stored validator
  for:
  - evidence-1
  - what
- id: quorum
  source: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  file: src/OctraLightClient.sol
  line: 146
  has: if (valid < QUORUM) revert QuorumNotReached();
  says: at least QUORUM validators must sign
  for:
  - what
- id: setonly
  source: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  file: src/OctraLightClient.sol
  lines:
  - 82
  - 88
  has: isValidator[v] = true;
  says: the validator list is written in the constructor loop, the only write to it in the source
  for:
  - action
  - evidence-2
  - justification
  - what
- id: hash
  source: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  file: src/OctraLightClient.sol
  line: 120
  has: h.validatorSetHash != VALIDATOR_SET_HASH
  says: each header must carry the validator set hash, an immutable fixed at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: q1
  call: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  fn: QUORUM()(uint256)
  is: '1'
  says: one signature is enough
  for:
  - what
- id: count
  call: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  fn: validatorCount()(uint256)
  is: '1'
  says: there is one validator
  for:
  - what
- id: v0
  call: '0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d'
  fn: validators(uint256)(address)
  args:
  - '0'
  is: '0x33f61fd783a92f04352eed64c43219ef1e327a51'
  says: the one validator
  for:
  - evidence-3
  - justification
  - what
- id: deleg
  code: '0x33f61fd783a92f04352eed64c43219ef1e327a51'
  is: delegation
  target: '0x612373d7003d694220f7800eeaf8e3924c0951d3'
  says: the validator's account holds an EIP-7702 delegation, not real code
  for:
  - evidence-3
  - what
- id: signercode
  replay: '0x8eafce8220c7bb8c05dd667e5646999246576d451506bbd82bdd4b52974cf013'
  run: eip8151_signer_code
  ok: false
  says: a real direct submitHeader reverts once the validator's account has real code
  for:
  - what
- id: "who-sends"
  source: "0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d"
  file: "src/OctraLightClient.sol"
  line: 111
  has: "function submitHeader("
  says: "submitHeader doesn't limit who sends it: any account can bring the signature"
  for:
  - what
  - justification
  - notes
- id: bridge-lc
  call: "0xe7ed69b852fd2a1406080b26a37e8e04e7da4cae"
  fn: "lightClient()(address)"
  is: "0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d"
  says: "the bridge reads this light client"
  for:
  - what
  - evidence-2
- id: bridge-lc-fixed
  source: "0xe7ed69b852fd2a1406080b26a37e8e04e7da4cae"
  file: "src/EthereumBridge.sol"
  line: 31
  has: "IOctraLightClient public immutable lightClient;"
  says: "the bridge cannot be pointed to another light client"
  for:
  - evidence-2
  - justification
- id: bridge-root
  source: "0xe7ed69b852fd2a1406080b26a37e8e04e7da4cae"
  file: "src/EthereumBridge.sol"
  lines:
  - 150
  - 151
  has: "if (bridgeRoot == bytes32(0)) revert UnknownHeader();"
  says: "a mint without a signed header for its epoch reverts"
  for:
  - what
  - evidence-2
  - justification
- id: minted
  call: "0xe7ed69b852fd2a1406080b26a37e8e04e7da4cae"
  fn: "outstandingSupply()(uint256)"
  is: 210215760514557
  says: "the bridge has 210,215,760 wrapped OCT outstanding: it is in use"
  for:
  - what
  - notes
- id: woct-admin
  call: "0x4647e1fe715c9e23959022c2416c71867f5a6e80"
  fn: "hasRole(bytes32,address)(bool)"
  args:
  - "0x0000000000000000000000000000000000000000000000000000000000000000"
  - "0x775fc955a3b960c9f722d33e1461af760c7bfcc5"
  is: true
  says: "0x775f...fcc5 administers the wrapped token's roles"
  for:
  - evidence-3
  - justification
  - action
- id: woct-grant
  call: "0x4647e1fe715c9e23959022c2416c71867f5a6e80"
  data: "0x2f2ff15d52ba824bfabc2bcfcdf7f0edbb486ebb05e1836c90e78047efeb949990f72e5f0000000000000000000000001111111111111111111111111111111111111111"
  from: "0x775fc955a3b960c9f722d33e1461af760c7bfcc5"
  is: "0x"
  says: "it can give another bridge the right to mint"
  for:
  - evidence-3
  - justification
  - action
- id: woct-admin-live
  nonce: "0x775fc955a3b960c9f722d33e1461af760c7bfcc5"
  min: 100
  says: "that account sends transactions"
  for:
  - evidence-3
  - justification
- id: admin-no-code
  code: "0x775fc955a3b960c9f722d33e1461af760c7bfcc5"
  is: empty
  says: "that administrator is a plain account without code"
  for: ["evidence-3", "what", "justification", "action", "notes"]
- id: bridge-eth
  call: "0xca11bde05977b3631167028862be2a173976ca11"
  fn: "getEthBalance(address)(uint256)"
  args: ["0xe7ed69b852fd2a1406080b26a37e8e04e7da4cae"]
  is: 0
  says: "the bridge holds no ETH"
  for: ["notes"]
- id: bridge-woct
  call: "0x4647e1fe715c9e23959022c2416c71867f5a6e80"
  fn: "balanceOf(address)(uint256)"
  args: ["0xe7ed69b852fd2a1406080b26a37e8e04e7da4cae"]
  is: 0
  says: "the bridge holds no wrapped OCT"
  for: ["notes"]
- id: bridge-no-transfer
  bytecode: "0xe7ed69b852fd2a1406080b26a37e8e04e7da4cae"
  has: "a9059cbb"
  absent: true
  says: "the bridge's code has no token transfer call: it mints and burns only"
  for: ["notes"]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
reviews:
- who: r-c01ca57d, the row's refuter
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-61, the reader who settled the row
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: OctraLightClient has one validator stored only by its constructor, an immutable validator-set hash
    and no upgrade: moved to fixed-signer, INFORMATIONAL under PQ-17 (a new light client is the fix). Stays a candidate:
    which contracts read bridgeRootOf is open. Refuter agreed; no reader corrections.'
- who: "reader-61"
  date: 2026-12-10
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: submitHeader requires ecrecover to return a stored validator (lines 138-140); validators are written only in the constructor (82-88); QUORUM=1, one validator, 7702-delegated at the block"
  claims: "fbb6a0cb8dbb97fd5a4c8445f3428b657175b9cb296b569d4c7956d94f55a151"
- who: "skylenet:T-01a2bf16-6628-7608-8329-4e03ceb26090, DeepSeek"
  date: 2026-12-29
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, cmd:python3 /home/user/workspace/.amp/in/orb-backup/reader.py {prompt} {folder}: Claims match checks: one validator with 7702 delegation, ecrecover-only, immutable bridge light client, admin plain key can grant mint role."
  claims: "73ec3c241c8824863db06b460718018693a9f975a04042f9927242b2dd5a5513"
related: []
---

## What happens

Octra's bridge mints wrapped OCT only against a header that this light client's one validator signed. Nothing replaces the validator. If its account takes real code, headers stop: users who sent OCT to Ethereum can't mint it and can't make it vouch. Only a new bridge by the live admin helps.

## Evidence

- [submitHeader](https://etherscan.io/address/0xc01ca57dc7f7c4b6f1b6b87b85d79e5ddf0df55d#code) recovers each signature with ecrecover and rejects any signer not in the list, which only the constructor writes.
- The [bridge](https://etherscan.io/address/0xe7ed69b852fd2a1406080b26a37e8e04e7da4cae#code) mints only against a root this light client holds, and its light client is fixed.
- An account without code [administers](https://etherscan.io/address/0x4647e1fe715c9e23959022c2416c71867f5a6e80) the wrapped token and can grant a new bridge the right to mint.

## Reviewer notes

### Mechanism

submitHeader (lines 111-158) checks the header's version, chain ids, bridge id and validatorSetHash against immutables (line 120), hashes it, then for each 65-byte signature calls ecrecover (line 138), reverts on a zero address, requires isValidator[signer] (line 140) and strictly increasing signers, and requires at least QUORUM valid signatures (line 146). isValidator and validators are written only in the constructor loop (lines 82-91); QUORUM and VALIDATOR_SET_HASH are immutables. At the block validatorCount and QUORUM are 1 and validators(0) is 0x33f61fd783a92f04352eed64c43219ef1e327a51, which holds an EIP-7702 delegation, so it still recovers under EIP-8151. If it takes real code, ecrecover returns zero and every header reverts with InvalidSignature; the replay of a real submitHeader with code at the signer reverts. The contract is not paused. Amended text: users who sent OCT need the header and can't make the validator vouch; nothing here replaces it: unfixed third-party (patterns.md PQ-17). Rated HIGH: their OCT is out of reach until the live admin 0x775fc955 deploys a new bridge and grants it the mint role.

### Checks

- Holds at the block: no ETH; no token was ever sent to it.
- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a validator with code: submitHeader has none (lines 131-144).
- Ruled out: a function that replaces the validator: no function outside the constructor writes isValidator or validators; QUORUM and VALIDATOR_SET_HASH are immutable, and the AccessControl roles only pause (guardian) and unpause (admin). The tool reads no proxy, so only a new deployment changes the key.
- Ruled out: a signature checked again after others relied on it: a header is checked once, in the call that submits it; a relayer holding a signed header has acted on nothing it loses.
- Ruled out: dormancy: paused() is false at the block, and the replayed header transaction 0x8eafce8220c7bb8c05dd667e5646999246576d451506bbd82bdd4b52974cf013 succeeded.
- Who relies on it: EthereumBridge 0xe7ed69b8 (verifyAndMint, lines 132-168). Wrapped OCT already minted can still be burned back to Octra without a header, so only OCT on its way to Ethereum is behind the signature. This contract holds no ETH and never received a token. The bridge holds no ETH and no wrapped OCT, and its code has no token transfer.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-10: reviewed again and rewritten from checks that were re-run.
- 2026-12-28: moved from fixed/ to triage/ with unfixed third-party: the one who loses can't make the key vouch, and no direct call replaces it (#209).
- 2026-12-28: re-rated from INFORMATIONAL to HIGH: the bridge that reads its roots was found (census on #6038).
- 2026-12-28: #6034: a check reads what it holds.
- 2026-12-28: what the bridge holds and the admin's empty code are now read (a reader's objection, batch 10, #6034).

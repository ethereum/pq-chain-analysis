---
id: funteams-00000000-rotate-signer-before-migrating
format: 2
title: mint.fun teams NFT stops minting and unlocking if its signer takes real code
status: confirmed
severity: INFORMATIONAL
justification: Nothing breaks unless the signer's account takes real code, and the owner can set a new signer first.
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x0000000050ab90ba19f160545f9d275b98671c10'
  name: FunTeams
  code: verified
  code_url: https://etherscan.io/address/0x0000000050ab90ba19f160545f9d275b98671c10#code
  copies: 1
  upgradeable: 'no'
  admin: '0x56d7303fb0d0781c2fbef962d7f9461bf416916f'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 16
impact: liveness
action: Replace the signer with setSigner before the signer key's account moves to real code.
evidence_level: source
checks:
- id: mintsig
  source: '0x0000000050ab90ba19f160545f9d275b98671c10'
  file: src/Fundrop/teams/FunTeams.sol
  lines:
  - 52
  - 53
  has: if (recovered != signer) revert InvalidSignature();
  says: mint recovers the signature with ECDSA and reverts unless it is the stored signer
  for:
  - evidence-1
  - justification
  - what
- id: unlocksig
  source: '0x0000000050ab90ba19f160545f9d275b98671c10'
  file: src/Fundrop/teams/FunTeams.sol
  lines:
  - 124
  - 127
  has: address recovered = ECDSA.tryRecoverCalldata(keccak256(abi.encodePacked(tokenID, msg.sender)), signature);
  says: unlockToken recovers the signer's signature over the token and holder and reverts unless it is the stored
    signer
  for:
  - evidence-1
  - what
- id: signer
  call: '0x0000000050ab90ba19f160545f9d275b98671c10'
  fn: signer()(address)
  is: '0xf0000e2a7aa452963272e7f934587e47bf2bab27'
  says: the stored signer at the block
  for:
  - what
- id: setsigner
  source: '0x0000000050ab90ba19f160545f9d275b98671c10'
  file: src/Fundrop/teams/FunTeams.sol
  lines:
  - 85
  - 87
  has: function setSigner(address _signer) public onlyOwner {
  says: the owner replaces the signer
  for:
  - action
  - evidence-2
  - justification
  - what
- id: owner
  call: '0x0000000050ab90ba19f160545f9d275b98671c10'
  fn: owner()(address)
  is: '0x56d7303fb0d0781c2fbef962d7f9461bf416916f'
  says: the owner at the block
  for:
  - action
  - evidence-2
  - justification
  - what
- id: ownercode
  code: '0x56d7303fb0d0781c2fbef962d7f9461bf416916f'
  is: empty
  says: the owner is an account without code
  for:
  - evidence-2
  - justification
- id: ownernonce
  nonce: '0x56d7303fb0d0781c2fbef962d7f9461bf416916f'
  is: 186
  says: the owner has sent 186 transactions
  for:
  - evidence-2
  - justification
- id: mintend
  call: '0x0000000050ab90ba19f160545f9d275b98671c10'
  fn: mintEnd()(uint256)
  is: 1689274800
  says: minting ended at 2023-07-13 19:00 UTC
  for:
  - what
- id: now
  call: '0xca11bde05977b3631167028862be2a173976ca11'
  fn: getCurrentBlockTimestamp()(uint256)
  is: 1794969479
  says: the block time is 2026-11-18, after mintEnd
  for:
  - what
- id: mintclosed
  source: '0x0000000050ab90ba19f160545f9d275b98671c10'
  file: src/Fundrop/teams/FunTeams.sol
  line: 50
  has: if (block.timestamp > mintEnd) revert MintClosed();
  says: mint reverts after mintEnd
  for:
  - what
- id: setmintend
  source: '0x0000000050ab90ba19f160545f9d275b98671c10'
  file: src/Fundrop/teams/FunTeams.sol
  lines:
  - 89
  - 91
  has: function setMintEnd(uint256 _mintEnd) public onlyOwner {
  says: the owner can set a new mint end
  for:
  - what
- id: unlockedslot
  storage: '0x0000000050ab90ba19f160545f9d275b98671c10'
  slot: 15
  is: '0x0000000000000000000000000000000000000000000000000000000000000000'
  says: 'the slot holding _initialized and _tokensUnlocked is zero: transfers are off'
  for:
  - what
- id: globallock
  source: '0x0000000050ab90ba19f160545f9d275b98671c10'
  file: src/Fundrop/teams/FunTeams.sol
  line: 119
  has: if (!_tokensUnlocked) revert NonTransferrable();
  says: transfers need the global unlock flag
  for:
  - what
- id: settokensunlocked
  source: '0x0000000050ab90ba19f160545f9d275b98671c10'
  file: src/Fundrop/teams/FunTeams.sol
  lines:
  - 103
  - 104
  has: function setTokensUnlocked(bool tokensUnlocked_) public onlyOwner {
  says: the owner turns transfers on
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
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-78, the reader who settled the row
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 're-rated: FunTeams (mint.fun !teams): mint and unlockToken need a Solady ECDSA signature of one stored
    signer (no code), which the live owner replaces with setSigner; both paths dormant but reopenable. PQ-17 migration
    notice, INFORMATIONAL (was LOW). Refuter agreed; no corrections.'
- who: "reader-78"
  date: 2026-12-11
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check and replay re-runs as stated; an INFORMATIONAL migration notice"
  claims: "b9cffd3fb941bad7b5c3f2ba326ed63c84407a428d1106851a6dda6086da46c7"
related: []
---

## What happens

Minting a token, or unlocking one for transfer, needs an ECDSA signature from one stored signer key. Minting has been closed since July 2023 and transfers are switched off; the owner can reopen both. If the signer's account takes real code, both refuse signatures until the owner sets a new signer.

## Evidence

- [mint and unlockToken](https://etherscan.io/address/0x0000000050ab90ba19f160545f9d275b98671c10#code) recover the signature with ECDSA and revert unless it is the stored signer.
- [setSigner](https://etherscan.io/address/0x0000000050ab90ba19f160545f9d275b98671c10#code) lets the [owner](https://etherscan.io/address/0x56d7303fb0d0781c2fbef962d7f9461bf416916f), an account with 186 transactions sent, replace the signer.

## Reviewer notes

### Mechanism

mint (FunTeams.sol lines 48-57) requires the price, block.timestamp <= mintEnd and one mint per account, then recovers keccak256(msg.sender) with Solady tryRecoverCalldata and reverts unless it equals the stored signer. unlockToken (lines 124-130) lets a token's holder set tokenIsUnlocked with the signer's signature over (tokenId, holder). Transfers and approvals also need the global _tokensUnlocked flag (lines 118-122), which only the owner sets (line 103). setSigner (lines 85-87, onlyOwner) replaces the signer; setMintEnd (lines 89-92, onlyOwner) reopens minting. Solady's recovery forwards all gas to the precompile, so nothing breaks under the change with nobody migrating. At the block the signer is 0xf000...ab27, an account without code that has sent no transaction; the owner 0x56d7...916f is an account without code with nonce 186; mintEnd is 1689274800 (2023-07-13) and the block time 1794969479; storage slot 15 (_initialized, _tokensUnlocked) is zero.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-size path for a signer with code: mint and unlockToken compare the recovered address only (lines 52-53, 126-127).
- Ruled out: a fixed gas amount: tryRecoverCalldata calls the precompile with gas() (ECDSA.sol line 278).
- Ruled out: path closed for good: the owner is a live account without code (nonce 186) and can reopen minting with setMintEnd and turn on transfers with setTokensUnlocked.
- Ruled out: direct path: the owner can unlock a token without a signature through setTokenLock (lines 107-110); a holder has no direct path, and minting has none.
- Ruled out: recent use: the dossier lists 16 calls in the 90 days to the block; the three traced recovered nothing here. The 10,916 recoveries it records (July 2023) all returned the current signer.
- Ruled out: holdings: the scaffold reads no ETH and no priced tokens; other tokens were not read, so the card says nothing about what it holds.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-11: reviewed again and rewritten from checks that were re-run.

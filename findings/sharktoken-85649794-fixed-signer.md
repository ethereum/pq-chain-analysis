---
id: sharktoken-85649794-fixed-signer
format: 2
title: SharkToken airdrop claims need a signer key that cannot take real code
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, claimants lose the airdrop and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x8564979416c8f6feb87c7449502218ed7bce5f82'
  name: SharkToken
  code: verified
  code_url: https://etherscan.io/address/0x8564979416c8f6feb87c7449502218ed7bce5f82#code
  copies: 1
  upgradeable: 'no'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 1
impact: liveness
unfixed: third-party
evidence_level: source
checks:
- id: recover
  source: '0x8564979416c8f6feb87c7449502218ed7bce5f82'
  file: contracts/SharkToken.sol
  line: 47
  has: require(ecrecover(digest, v, r, s) == cSigner, "Invalid Signer");
  says: claim recovers the signature with ecrecover and requires it to equal cSigner
  for:
  - evidence-1
  - justification
  - what
- id: keyset
  source: '0x8564979416c8f6feb87c7449502218ed7bce5f82'
  file: contracts/SharkToken.sol
  line: 13
  has: address private cSigner = 0x7Ad857Fc8952106440897F8E3A6B0d971BaF80eE;
  says: cSigner is set to one address where it is declared
  for:
  - evidence-1
  - justification
  - what
- id: keyslot
  storage: '0x8564979416c8f6feb87c7449502218ed7bce5f82'
  slot: '0x0a'
  is: '0x0000000000000000000000007ad857fc8952106440897f8e3a6b0d971baf80ee'
  says: storage slot 10 holds that address at the block
  for:
  - justification
  - what
- id: nosetter
  source: '0x8564979416c8f6feb87c7449502218ed7bce5f82'
  file: contracts/SharkToken.sol
  lines:
  - 38
  - 41
  has: function setConfig(address _uniswapPair, uint256 _maxHoldingAmount) external onlyOwner {
  says: setConfig, the only configuration setter, writes the pair and the cap, not the signer
  for:
  - what
- id: signer-eoa
  code: '0x7ad857fc8952106440897f8e3a6b0d971baf80ee'
  is: empty
  says: the signer's account has no code at the block
  for:
  - what
- id: pays
  source: '0x8564979416c8f6feb87c7449502218ed7bce5f82'
  file: contracts/SharkToken.sol
  line: 50
  has: IERC20(address(this)).transfer(msg.sender, _amount*10**decimals());
  says: claim pays from the contract's own token balance
  for:
  - what
- id: overdraw
  source: '0x8564979416c8f6feb87c7449502218ed7bce5f82'
  file: '@openzeppelin/contracts/token/ERC20/ERC20.sol'
  line: 229
  has: 'require(fromBalance >= amount, "ERC20: transfer amount exceeds balance");'
  says: a transfer above the sender's balance reverts
  for:
  - what
- id: empty
  call: '0x8564979416c8f6feb87c7449502218ed7bce5f82'
  fn: balanceOf(address)(uint256)
  args:
  - '0x8564979416c8f6feb87c7449502218ed7bce5f82'
  is: '0'
  says: the contract holds no SHARK at the block
  for:
  - evidence-2
  - what
- id: who-sends
  source: '0x8564979416c8f6feb87c7449502218ed7bce5f82'
  file: 'contracts/SharkToken.sol'
  line: 46
  has: 'bytes32 digest = keccak256(abi.encodePacked(msg.sender, _amount));'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: r-85649794, the row's refuter
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  note: agree, no objection
- who: reader-3, the reader who settled the row
  date: 2026-12-07
  by: ai-assisted
  verdict: confirmed
  rating: INFORMATIONAL
  note: 'moved: SharkToken airdrop claims need a signer key that cannot take real code. SharkToken pays airdrop
    tokens to callers who present a signature from one key fixed in its code. No function replaces that key, so
    claims stop if its account takes real code; an EIP-7702 delegation keeps working. The contract holds no tokens
    at the block, so a claim for any real amount reverts. INFORMATIONAL PQ-17 (confirmed), moved from the old entry.
    Refuter agree.'
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-24
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: claimants need the key's signature and lose the airdrop; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "bc39460d69c8acab67460ff93db1248cfbd0d301f4470a19b6bbd972aa50715d"
related: []
---

## What happens

SharkToken pays airdrop tokens to callers who present a signature from one key fixed in its code. No function replaces that key, so claims stop if its account takes real code. The contract holds no tokens at the block, so a claim for any real amount reverts. Claimants can't make the key vouch.

## Evidence

- [claim](https://etherscan.io/address/0x8564979416c8f6feb87c7449502218ed7bce5f82#code) requires ecrecover to equal the key stored at deployment.
- The contract's own token balance at the block is zero; [its page](https://etherscan.io/address/0x8564979416c8f6feb87c7449502218ed7bce5f82#code) has the code.

## Reviewer notes

### Mechanism

claim (SharkToken.sol, lines 43-51) hashes the caller and the amount, recovers the signer with ecrecover and requires it to equal cSigner, then transfers the amount from the contract's own balance to the caller. cSigner is a storage variable set in its declaration (line 13) and read at the block from slot 10. The only functions that write state are setBots, setConfig, burn and claim (setBots writes bots, setConfig the pair and the cap, burn the caller's balance, claim the airdrops flag); the inherited ERC20 and Ownable code never touch slot 10. The owner is the zero address. Under EIP-8151 the recovery returns nothing once the signer account holds real code, so every claim reverts with Invalid Signer. Under the amended EIP-8151 only the key's own code could vouch for its signature. Claimants lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: A function that replaces the key: none in lines 20-51, and the owner is the zero address, so even owner-only setters would be uncallable.
- Ruled out: An ERC-1271 path: claim has none; it only calls ecrecover (line 47).
- Ruled out: Claims already paid out: the airdrops flag in claim is set only for the caller; nothing is rechecked later, so this is not a signature held by another party.
- Ruled out: The signer's state: 0x7ad857fc8952106440897f8e3a6b0d971baf80ee has no code and nonce 0 at the block; it recovered in 91 calls to this contract (blocks 18,071,298 to 18,090,852, from the study's table, not re-read here).
- Ruled out: Dormancy is not closure: the contract holds no tokens, but anyone can send SHARK to it and reopen claims, so the path is not closed for good.
- Ruled out: Who holds the signer key: nothing on chain or in the source names it, so no action is written.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-12-07: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).

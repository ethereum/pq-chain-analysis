---
id: lemonoodles-33d95814-fixed-signer
format: 2
title: 'Lemonoodles: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, minters lose the mint and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d'
  name: Lemonoodles
  code: verified
  code_url: https://etherscan.io/address/0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d#code
  copies: 1
  upgradeable: 'no'
  admin: '0xdbee7ad6c7d51994a09b655ca5a7b3104edcc77b'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 6
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d'
  file: Lemondoodles.sol
  line: 82
  has: require(keccak256(abi.encode(msg.sender, maxMints)).toEthSignedMessageHash().recover(signature) == _signer,
    ER
  says: whitelistMint recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: written
  source: '0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d'
  file: Lemondoodles.sol
  line: 53
  has: address _signer = 0x402C5b659503ec988e4ad02F681f3C50F329e0b5;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x402c5b659503ec988e4ad02f681f3c50f329e0b5'
  is: empty
  says: 'the address recovered in the latest signature check on record has no code: an ECDSA key controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d'
  file: 'Lemondoodles.sol'
  line: 82
  has: 'require(keccak256(abi.encode(msg.sender, maxMints)).toEthSignedMessageHash().recover(signature) == _signer, ERROR_INVALID_SIGNATURE);'
  says: 'the signed data names the caller, so the user sends the call'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d'
  data: '0xec596b720000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 35000000000000000
  reverts_with: "nvalid signature"
  says: "a whitelist mint with a wrong signature passes the flag, the cap and the price and stops at the signature"
  for: [notes]
- id: state-1
  call: '0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d'
  fn: whitelistSaleState()(bool)
  is: true
  says: "the whitelist sale is on"
  for: [notes]
- id: state-2
  call: '0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d'
  fn: totalSupplyPublic()(uint256)
  is: "1634"
  says: "1,634 public tokens minted"
  for: [notes]
- id: guard-1
  source: '0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d'
  file: "Lemondoodles.sol"
  line: 24
  has: "uint constant MAX_SUPPLY = 7777;"
  says: "the cap, 7,777 tokens"
  for: [notes]
- id: guard-2
  source: '0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d'
  file: "Lemondoodles.sol"
  line: 25
  has: "uint constant RESERVED = 20;"
  says: "of which 20 are reserved"
  for: [notes]
- id: guard-3
  source: '0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d'
  file: "Lemondoodles.sol"
  line: 129
  has: "function setSaleStates(bool publicState, bool whitelistState) external onlyOwner {"
  says: "the owner sets the sale flags"
  for: [notes]
- id: owner-now
  call: '0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d'
  fn: owner()(address)
  is: '0xdbee7ad6c7d51994a09b655ca5a7b3104edcc77b'
  says: "the owner at the block"
  for: [notes]
- id: owner-key
  code: '0xdbee7ad6c7d51994a09b655ca5a7b3104edcc77b'
  is: empty
  says: "the owner is a plain account"
  for: [notes]
- id: full-run
  ref: 'https://github.com/ethereum/pq-chain-analysis/blob/445367fc9a05aeaf906524e9c6e9f3e32e71f928/signed-path-runs/README.md'
  says: "the run of the whole signed function at the block, with the signature test answered as the signer would"
  for: [notes]
sources:
- study: eip-8151-impact
  who: Claude (families read, judged from bytecode or placed by measured rules; active ones replayed on real transactions)
  date: 2026-11-19
  by: ai-assisted
  verdict: reported
  rating: LOW
reviews:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-23
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: minters need the key's signature and lose the mint; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "fb9adb565efbd7354b010a09259e88ee8407e9cd17a6e02a5eff9982fbfcd847"
- who: "skylenet:T-01a2b680-1cef-71e0-8d24-106a5ae8e224, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every check re-ran clean at the block, and the new reading of whether the signed function can still run holds against the source and the state."
  claims: "413726e5b286d08e3c4e03afa64bf583840b4bfd42441ad23348dc0b6f324bf5"
related: []
---

## What happens

Lemonoodles accepts a call to whitelistMint only with an ECDSA signature of a signer fixed at deployment. If that account takes real code its signatures are refused. Minters can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [whitelistMint](https://etherscan.io/address/0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x33d958140885adf9f9ab5cf3af2976ad7c2a0c5d#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x402c…e0b5](https://etherscan.io/address/0x402c5b659503ec988e4ad02f681f3c50f329e0b5), an account without code.

## Reviewer notes

### Mechanism

whitelistMint (Lemondoodles.sol, line 75) recovers a signer on line 82 and tests it on line 82 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. _signer is written on line 53 of Lemondoodles.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Minters lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: whitelistMint needs its sale flag on, as it is now. 1,634 of 7,757 public tokens are minted, and the signature sets how many an account may mint. Only the owner, the plain account 0xdbee7ad6, can change that (setSaleStates). With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2022-03-01, recovering 0x402c…e0b5; 6 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).

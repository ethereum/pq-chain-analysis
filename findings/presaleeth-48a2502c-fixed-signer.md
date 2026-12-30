---
id: presaleeth-48a2502c-fixed-signer
format: 2
title: 'PresaleEth: its signer cannot be replaced and must not take real code'
status: confirmed
severity: INFORMATIONAL
justification: 'If the key takes real code, buyers lose the presale purchase and can''t make it vouch; nothing replaces it.'
category: migration-notice
pattern: PQ-17
study: eip-8151-impact
as_of: 2026-11-18
block: 26438999
contract:
  address: '0x48a2502cac94952e80ef9112b240c565d210170f'
  name: PresaleEth
  code: verified
  code_url: https://etherscan.io/address/0x48a2502cac94952e80ef9112b240c565d210170f#code
  copies: 1
  upgradeable: 'no'
  admin: '0x1cf9ffb24cbfb6909950dea1543c121a622d5683'
value:
  usd: 0
  basis: held
activity:
  txs_90d: 0
impact: liveness
unfixed: third-party
action: Keep the signer's account free of real code, or deploy a replacement with a new signer first.
evidence_level: source
checks:
- id: recover
  source: '0x48a2502cac94952e80ef9112b240c565d210170f'
  file: contracts/PresaleEth.sol
  line: 70
  has: address signer = ethSignedMessageHash.recover(signature);
  says: verify recovers a signer with ECDSA
  for:
  - evidence-1
  - justification
  - what
- id: no-1271
  bytecode: '0x48a2502cac94952e80ef9112b240c565d210170f'
  has: 1626ba7e
  absent: true
  says: the code holds no ERC-1271 isValidSignature selector
  for:
  - evidence-1
  - what
- id: no-1271-legacy
  bytecode: '0x48a2502cac94952e80ef9112b240c565d210170f'
  has: 20c13b0b
  absent: true
  says: the code holds no legacy isValidSignature selector
  for:
  - evidence-1
  - what
- id: match
  source: '0x48a2502cac94952e80ef9112b240c565d210170f'
  file: contracts/PresaleEth.sol
  line: 71
  has: return signer == signerAddress;
  says: the recovered address must be a signer fixed at deployment
  for:
  - evidence-1
  - justification
  - what
- id: written
  source: '0x48a2502cac94952e80ef9112b240c565d210170f'
  file: contracts/PresaleEth.sol
  line: 52
  has: signerAddress = signerAddress_;
  says: the signer is written here, at deployment
  for:
  - action
  - evidence-2
  - justification
  - what
- id: signer-code
  code: '0x976ea74026e726554db657fa54763abd0c3a0aa9'
  is: delegation
  target: '0x8a67b5020ee254ef48e3b6a04927f39baf7e408a'
  says: 'the address recovered in the latest signature check on record holds an EIP-7702 delegation: an ECDSA key
    still controls it'
  for:
  - action
  - evidence-3
  - justification
  - what
- id: who-sends
  source: '0x48a2502cac94952e80ef9112b240c565d210170f'
  file: 'contracts/PresaleEth.sol'
  line: 154
  has: '(success, ) = payable(msg.sender).call{value: chargeBack}("");'
  says: 'depositCoin gives the result to its sender, who brings the signature'
  for:
  - what
  - justification
  - notes
- id: still-runs
  call: '0x48a2502cac94952e80ef9112b240c565d210170f'
  data: '0xba401ccd0000000000000000000000007e57000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  value: 100000000000000000
  reverts_with: "verification_failed"
  says: "a purchase in ETH with a wrong signature passes the pause and stops at the signature"
  for: [notes]
- id: stops-1
  call: '0x48a2502cac94952e80ef9112b240c565d210170f'
  data: '0xff107a9b00000000000000000000000000000000000000000000000000000000000f42400000000000000000000000007e57000000000000000000000000000000000abc00000000000000000000000000000000000000000000000000000000000000600000000000000000000000000000000000000000000000000000000000000041000000000000000000000000000000000000000000000000000000000000000111111111111111111111111111111111111111111111111111111111111111111b00000000000000000000000000000000000000000000000000000000000000'
  from: '0xc02aaa39b223fe8d0a0e5c4f27ead9083c756cc2'
  reverts_with: "verification_failed"
  says: "so does one in USDT"
  for: [notes]
- id: state-1
  call: '0x48a2502cac94952e80ef9112b240c565d210170f'
  fn: paused()(bool)
  is: false
  says: "the pause is off"
  for: [notes]
- id: state-2
  call: '0x48a2502cac94952e80ef9112b240c565d210170f'
  fn: currentStageAmount()(uint256)
  is: "18577"
  says: "18,577 tokens left in the stage"
  for: [notes]
- id: state-3
  call: '0x48a2502cac94952e80ef9112b240c565d210170f'
  fn: stageIterator()(uint256)
  is: "0"
  says: "the current stage is number 0"
  for: [notes]
- id: guard-1
  source: '0x48a2502cac94952e80ef9112b240c565d210170f'
  file: "contracts/PresaleEth.sol"
  line: 117
  has: "function unpause() external onlyOwner {"
  says: "the owner lifts the pause"
  for: [notes]
- id: guard-2
  source: '0x48a2502cac94952e80ef9112b240c565d210170f'
  file: "contracts/PresaleEth.sol"
  line: 103
  has: "function setStage(uint128 cost, uint128 amount, uint128 maxAmount) external onlyOwner {"
  says: "the owner opens a new stage"
  for: [notes]
- id: owner-now
  call: '0x48a2502cac94952e80ef9112b240c565d210170f'
  fn: owner()(address)
  is: '0x1cf9ffb24cbfb6909950dea1543c121a622d5683'
  says: "the owner at the block"
  for: [notes]
- id: owner-key
  code: '0x1cf9ffb24cbfb6909950dea1543c121a622d5683'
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
  note: "tools/verify_card.py, another model, from --prepare: buyers need the key's signature and lose the presale purchase; the who-sends check shows who brings it; no function replaces the key; nothing already paid or owed waits on it"
  claims: "167557ccf843c8ad85278a5916919e64078f834bc92132c75d200f16c3def647"
- who: "skylenet:T-01a2b4f2-2cf7-77de-be41-04e0fefdb49b, Claude"
  date: 2026-12-28
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: the full run of runs.json at 445367fc passes on a fork of the block with ecrecover answered as the signer, and the same call without that stops at the signature; the guards named match the source"
  claims: "2f3aeb75079033cd1594b1e333163720ac802294b368f3c4e3fcd6191e88c117"
related: []
---

## What happens

PresaleEth checks an ECDSA signature in verify and accepts only a signer fixed at deployment. If that account takes real code its signatures are refused. Buyers can't make the key vouch; an EIP-7702 delegation still works. The verified source has no function that replaces the signer.

## Evidence

- [verify](https://etherscan.io/address/0x48a2502cac94952e80ef9112b240c565d210170f#code) recovers the signature with ECDSA and accepts only a signer fixed at deployment; the code never asks that account.
- The signer is written [at deployment](https://etherscan.io/address/0x48a2502cac94952e80ef9112b240c565d210170f#code); the verified source has no function that writes it afterwards.
- The address recovered in its latest signature check on record is [0x976e…0aa9](https://etherscan.io/address/0x976ea74026e726554db657fa54763abd0c3a0aa9), an account with an EIP-7702 delegation, which keeps working.

## Reviewer notes

### Mechanism

verify (contracts/PresaleEth.sol, line 65) recovers a signer on line 70 and tests it on line 71 against a signer fixed at deployment. Neither isValidSignature selector is in the code, so that account is never asked. signerAddress is written on line 52 of contracts/PresaleEth.sol (at deployment); a search of every source file, libraries and constructors included, finds no other write, and the contract's own functions use no sstore and no delegatecall. The signer's account holds an EIP-7702 delegation to 0x8a67b5020ee254ef48e3b6a04927f39baf7e408a. Under EIP-8151 the recovery returns no address for an account with real code, so its signatures are refused; a delegated account still recovers. Under the amended EIP-8151 only the key's own code could vouch for its signature. Buyers lose here and the contract never calls the key's account, so nobody who loses can make it vouch: third-party.

### Checks

- Header facts: this address alone, at block 26,438,999.
- Ruled out: an ERC-1271 or code-test path for a signer with code: neither selector is in the code, and no function that recovers has such a branch.
- The signed function can still run: depositCoin and depositUSDT need the pause off and tokens left in the stage: the pause is off, and 18,577 are left in stage 0. Each account has a limit per stage. Only the owner, the plain account 0x1cf9ffb2, can change that (pause, unpause, setStage). With the signature test answered as the signer would, a call passes at the block (check `full-run`).
- The contract last recovered a signature on record on 2024-10-06, recovering 0x976e…0aa9; 0 transactions called the address in the 90 days before the block.

### History

- 2026-11-19: reported by study eip-8151-impact.
- 2026-11-20: reviewed again and rewritten from checks that were re-run.
- 2026-12-23: #4903: moved back from fixed/ with unfixed third-party (the owner's ruling of that day).
- 2026-12-28: read whether the signed function can still run (#209).

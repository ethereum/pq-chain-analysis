---
id: edenburnminttokenpool-c8adf2f5-ccip-commit-signers
format: 2
title: "Forged CCIP signatures mint Eden Token on Ethereum"
status: confirmed
severity: MEDIUM
justification: "Forged CCIP signatures mint the token; its owner can change the router, once a safe one exists."
category: quantum-exposure
pattern: PQ-5
study:
as_of: 2026-12-24
block: 26700000
contract:
  address: "0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14"
  name: "EDENBurnMintTokenPool"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14#code
  proxy_of:
  copies: 2
  family: '0xa6123a6e9573e867b2da9e468b2ec0591e519445cac8c3ae3896c897128fa901'
  upgradeable: "no"
  admin: "0xc50c13087770fbbe393ee9dc30601d98aafc8b88"
value:
  usd: 0
  whose: users
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: "Point the pool at a router whose off-ramps check post-quantum signatures, once one exists; until then keep its limits low."
evidence_level: executed
checks:
- id: "payout"
  source: "0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14"
  file: "@chainlink/contracts-ccip/src/v0.8/ccip/pools/BurnMintTokenPoolAbstract.sol"
  line: 46
  has: "IBurnMintERC20(address(i_token)).mint(releaseOrMintIn.receiver, localAmount);"
  says: "a delivered message mints the tokens to its receiver"
  for: [what, evidence-2, justification, whose, notes]
- id: "validate"
  source: "0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14"
  file: "@chainlink/contracts-ccip/src/v0.8/ccip/pools/BurnMintTokenPoolAbstract.sol"
  line: 39
  has: "_validateReleaseOrMint(releaseOrMintIn);"
  says: "releaseOrMint first validates the message and its caller"
  for: [what, evidence-1, notes]
- id: "onlyramp"
  source: "0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14"
  file: "@chainlink/contracts-ccip/src/v0.8/ccip/pools/TokenPool.sol"
  line: 227
  has: "_onlyOffRamp(releaseOrMintIn.remoteChainSelector);"
  says: "only an off-ramp the router lists for that source chain may call"
  for: [what, evidence-1, notes]
- id: "router"
  call: "0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14"
  fn: "getRouter()(address)"
  is: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  says: "the pool trusts the CCIP router at 0x80226fc0"
  for: [what, evidence-1, notes]
- id: "ramp"
  call: "0x80226fc0ee2b096224eeac085bb9a8cba1146f7d"
  fn: "isOffRamp(uint64,address)(bool)"
  args: ["11344663589394136015", "0x408428bca0e24a25ac8baac1b70f64af257717c3"]
  is: true
  says: "the router lists off-ramp 0x408428bc for one of the source chains of this pool"
  for: [what, evidence-1, notes]
- id: "lane"
  call: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  data: "0xe9d68a8e0000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x000000000000000000000000000000000000000000000000000000000000002000000000000000000000000080226fc0ee2b096224eeac085bb9a8cba1146f7d000000000000000000000000000000000000000000000000000000000000000100000000000000000000000000000000000000000000000000000000000000a00000000000000000000000000000000000000000000000000000000000000120000000000000000000000000000000000000000000000000000000000000016000000000000000000000000000000000000000000000000000000000000000010000000000000000000000000000000000000000000000000000000000000020000000000000000000000000000000000000000000000000000000000000002000000000000000000000000084a0797b31ac0d3e1d06157663dd4b18cffda18800000000000000000000000000000000000000000000000000000000000000010000000000000000000000002caafd3b4cf606220580c885bd2b448fb93dc03b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the only verifier this chain needs is the resolver 0x2caafd3b"
  for: [what, evidence-1, notes]
- id: "resolver"
  call: "0x2caafd3b4cf606220580c885bd2b448fb93dc03b"
  data: "0xc3a7ded600000000000000000000000000000000000000000000000000000000000000200000000000000000000000000000000000000000000000000000000000000004e9a05a2000000000000000000000000000000000000000000000000000000000"
  is: "0x0000000000000000000000007bce1a3297604cafa601f05799b6ed98e8c01b7f"
  says: "the resolver names the committee verifier 0x7bce1a32"
  for: [what, evidence-1, notes]
- id: "recover"
  source: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  file: "contracts/ccvs/components/SignatureQuorumValidator.sol"
  line: 88
  has: "address signer = ecrecover("
  says: "that verifier recovers each signature with ecrecover"
  for: [what, evidence-1, notes, justification]
- id: "membership"
  source: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  file: "contracts/ccvs/components/SignatureQuorumValidator.sol"
  line: 95
  has: "if (!cfg.signers.contains(signer)) revert UnauthorizedSigner();"
  says: "each recovered signer must be in the stored signer set"
  for: [what, evidence-1, notes]
- id: "quorum"
  call: "0x7bce1a3297604cafa601f05799b6ed98e8c01b7f"
  data: "0x3a3d72b50000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x00000000000000000000000000000000000000000000000000000000000000400000000000000000000000000000000000000000000000000000000000000009000000000000000000000000000000000000000000000000000000000000000f0000000000000000000000006722a9c4b8a0492114e21e8abdee19c0fa66fe830000000000000000000000001b60c7ce79210d8cccff9e5bd128cda33ce0b3a700000000000000000000000040774a7501e25b93e19d0022da355f25ced63f1a0000000000000000000000008a35c83918a4e7a51eac2b6a606a9ba2142e12dd000000000000000000000000f6dd5a06148804e4f9ca6c74093c47947f8af65500000000000000000000000006f0af205787aed73bf4ec85166d749251590b1e0000000000000000000000001337cdea9944c95e9ff0bd827fdc5c86bbfce72a0000000000000000000000005eecfc084cd6bd051e8491bd1f0893be683058de0000000000000000000000002b1b8318e0d70a022a0ea564e11df2c428744d46000000000000000000000000f4972d42e09b32856cff21e95031396a62cc55ec00000000000000000000000080e009ff98cf56bb14d322f6d561e64cc0fb62e0000000000000000000000000a2b7e6369a7a14c1b1d9d4e2e6039601ab6182d20000000000000000000000005cb8a9b6e94bb8124971bfadb6c9a3fddc1fa1eb000000000000000000000000ef486e0f86b6695e6bb5b497f042d5b2ed617b0000000000000000000000000022f8038f5c359417eedf55ade1acc9648fd8c7ac"
  says: "for that chain it holds 15 signers and needs 9 signatures"
  for: [what, evidence-1, notes]
- id: "token"
  call: "0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14"
  fn: "getToken()(address)"
  is: "0x24a3d725c37a8d1a66eb87f0e5d07fe67c120035"
  says: "the token of the pool is 0x24a3d725"
  for: [what, whose, notes]
- id: "name"
  call: "0x24a3d725c37a8d1a66eb87f0e5d07fe67c120035"
  fn: "name()(string)"
  is: "Eden Token"
  says: "that token calls itself Eden Token"
  for: [what, whose, notes]
- id: "registry"
  call: "0xb22764f98dd05c789929716d677382df22c05cb6"
  fn: "getPool(address)(address)"
  args: ["0x24a3d725c37a8d1a66eb87f0e5d07fe67c120035"]
  is: "0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14"
  says: "the CCIP token registry names this pool for the token"
  for: [what, evidence-1, notes]
- id: "limit"
  call: "0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14"
  data: "0xaf58d59f0000000000000000000000000000000000000000000000009d70576d8e253bcf"
  is: "0x0000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000006b2d04d7000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  says: "its inbound limit for that chain is off"
  for: [what, evidence-2, notes]
- id: "pays"
  call: "0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000002d5c9638bc12ce810fdc7419aa0000000000000000000000000024a3d725c37a8d1a66eb87f0e5d07fe67c1200350000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000074d0dd4551e4bf18e13c630c1a537faf323bb43c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  from: "0x408428bca0e24a25ac8baac1b70f64af257717c3"
  is: "0x0000000000000000000000000000000000002d5c9638bc12ce810fdc7419aa00"
  says: "on the word of the off-ramp the pool mints 920,043,914,455,108 EDEN to an account it names"
  for: [what, evidence-1, evidence-2, justification, whose, notes]
- id: "stranger"
  call: "0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14"
  data: "0x39077537000000000000000000000000000000000000000000000000000000000000002000000000000000000000000000000000000000000000000000000000000001000000000000000000000000000000000000000000000000009d70576d8e253bcf000000000000000000000000000000000000000000000000000000000000dead0000000000000000000000000000000000002d5c9638bc12ce810fdc7419aa0000000000000000000000000024a3d725c37a8d1a66eb87f0e5d07fe67c1200350000000000000000000000000000000000000000000000000000000000000140000000000000000000000000000000000000000000000000000000000000018000000000000000000000000000000000000000000000000000000000000001a000000000000000000000000000000000000000000000000000000000000000201111111111111111111111111111111111111111111111111111111111111111000000000000000000000000000000000000000000000000000000000000002000000000000000000000000074d0dd4551e4bf18e13c630c1a537faf323bb43c00000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000000"
  reverts_with: "0x728fe07b0000000000000000000000000000000000000000000000000000000000000000"
  says: "the same call from any other account is refused"
  for: [notes]
- id: "owner"
  call: "0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14"
  fn: "owner()(address)"
  is: "0xc50c13087770fbbe393ee9dc30601d98aafc8b88"
  says: "the owner of the pool is 0xc50c1308"
  for: [evidence-3, action, justification, notes]
- id: "safe"
  call: "0xc50c13087770fbbe393ee9dc30601d98aafc8b88"
  fn: "getThreshold()(uint256)"
  is: 3
  says: "the owner is a Safe that acts on 3 signatures"
  for: [evidence-3, notes]
- id: "safe-owners"
  call: "0xc50c13087770fbbe393ee9dc30601d98aafc8b88"
  fn: "getOwners()(address[])"
  is: ["0x818566e881e762beac64dc32f81ffc380680251a", "0x7bc9e6d3eea854ba118841c42b1b4701dc308349", "0x30c8223a96a7d8bb779e1046e7bbb25e8e7d790d", "0x08a0cdc0bb78c831a03ae2b2ba72c28331011161"]
  says: "the owner Safe has four owners and acts on three signatures"
  for: [evidence-3, notes]
- id: "setrouter"
  source: "0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14"
  file: "@chainlink/contracts-ccip/src/v0.8/ccip/pools/TokenPool.sol"
  lines: [171, 173]
  has: ") public onlyOwner {"
  says: "the owner can point the pool at another router"
  for: [evidence-3, action, justification, notes]
- id: "limitadmin"
  call: "0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14"
  fn: "getRateLimitAdmin()(address)"
  is: "0x0000000000000000000000000000000000000000"
  says: "the account that may change the limits besides the owner: none"
  for: [notes]
sources:
- who: "parithosh:01a257b2-46d3, Claude"
  date: 2026-12-25
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a2af17-9d1c-75ac-b50d-be078971e58d, DeepSeek"
  date: 2026-12-25
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: Every claim holds: 3-of-4 Safe, unlimited EDEN mint from the 9-of-15 verifier, owner and value re-read."
  claims: "206d50d20ea3b4f4666b8125d67215f17339c11236716be4160b82ca83801848"
related:
- offramp-26d3681d-commit-signer-quorum
- offramp-408428bc-ocr-don-ecdsa-signers
---

## What happens

This pool mints Eden Token on Ethereum when a CCIP off-ramp delivers a message. With nine forged keys of Chainlink's committee, a quantum attacker invents such messages and mints tokens to itself. No limit is set, so one message can mint any amount.

## Evidence

- [releaseOrMint](https://etherscan.io/address/0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14#code) acts only for an off-ramp the router lists, such as [this one](https://etherscan.io/address/0x408428bca0e24a25ac8baac1b70f64af257717c3#code), which accepts messages on ECDSA signatures from 9 of 15 signers.
- One message mints its receiver any amount of [EDEN](https://etherscan.io/token/0x24a3d725c37a8d1a66eb87f0e5d07fe67c120035): the call was simulated from that off-ramp.
- The pool's [owner](https://etherscan.io/address/0xc50c13087770fbbe393ee9dc30601d98aafc8b88), a Safe that acts on 3 of 4 signatures, can point it at another router.

## Reviewer notes

### Mechanism

releaseOrMint validates the message: the token, no curse on the source chain, an off-ramp the router lists, a known remote pool, and the inbound limit. It then mints the amount to the receiver. Off-ramp 0x408428bc (CCIP 2.0) asks one verifier for this chain, whose committee signs each message with ECDSA; the signatures are public in every message, so the signers' public keys are too. The mint was simulated from that off-ramp for 920,043,914,455,108 EDEN; from another account the same call reverts.

Rated MEDIUM: the owner runs the pool and can point it at another router, so the fix is in its own administration's hands, but off-ramps that check a post-quantum signature have to exist first. Lowering the limits or removing the chains only slows or closes the pool and is no fix.

### Checks

- eth_getCode at block 26,700,000: 13,601 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,700,000: 0xc50c13087770fbbe393ee9dc30601d98aafc8b88
- Sourcify for 0xc8adf2f51a35b0a9d8f74675b64c954ca2dcbc14: verified, name EDENBurnMintTokenPool
- value at block 26,700,000: 0.00 ETH + 0 priced tokens = $0
- Inbound limits by source chain (now, a day): none.
- Who sets the limits: the owner.

### History

- 2026-12-25: scaffolded by tools/new_finding.py at block 26700000.
- 2026-12-25: judgment written by script for #5421, from a read of every pool in CCIP's token registry; the amount, limits and owner re-read by a second script that sends a forged message through the off-ramp.
- 2026-12-25: read in full by hand: who can change the router and the limits was traced on chain, and the text corrected.

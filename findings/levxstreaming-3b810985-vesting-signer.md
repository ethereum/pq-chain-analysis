---
id: levxstreaming-3b810985-vesting-signer
format: 2
title: LevxStreaming starts others' non-Ethereum streams on one ECDSA signer
status: confirmed
severity: MEDIUM
justification: A forged signer starts any non-Ethereum claim to the caller; the owner can only swap ECDSA signers, so redeploy.
category: quantum-exposure
pattern: PQ-4
study:
as_of: 2026-12-16
block: 26641000
contract:
  address: "0x3b8109853b983fe60a4a0a2d03296f94f4c2c026"
  name: "LevxStreaming"
  project:
  label:
  code: verified
  code_url: https://etherscan.io/address/0x3b8109853b983fe60a4a0a2d03296f94f4c2c026#code
  proxy_of:
  copies: 1
  family:
  upgradeable: "no"
  admin: "0x0903f8892c06a99bf1d68088fab597a0762e0bc8"
value:
  usd: 0
  whose:
  basis: held
activity:
  txs_90d:
  last:
impact: funds-loss
action: Add no distribution of the non-Ethereum type, or redeploy with a post-quantum check of the signer.
evidence_level: source
checks:
- id: recover
  source: "0x3b8109853b983fe60a4a0a2d03296f94f4c2c026"
  file: "contracts/LevxStreaming.sol"
  line: 137
  has: "require(ECDSA.recover(ECDSA.toEthSignedMessageHash(leaf), v, r, s) == signer, \"LEVX: UNAUTHORIZED\");"
  says: "a non-Ethereum claim needs an ECDSA signature of the signer over (id, amount)"
  for: [what, evidence-1, justification]
- id: recipient
  source: "0x3b8109853b983fe60a4a0a2d03296f94f4c2c026"
  file: "contracts/LevxStreaming.sol"
  line: 106
  has: "streaming.recipient = msg.sender;"
  says: "the caller becomes the stream recipient"
  for: [what, evidence-1]
- id: pull
  source: "0x3b8109853b983fe60a4a0a2d03296f94f4c2c026"
  file: "contracts/LevxStreaming.sol"
  line: 109
  has: "IERC20(levx).safeTransferFrom(wallet, address(this), amount);"
  says: "start pulls the amount from the distribution's wallet"
  for: [what]
- id: pay
  source: "0x3b8109853b983fe60a4a0a2d03296f94f4c2c026"
  file: "contracts/LevxStreaming.sol"
  line: 149
  has: "IERC20(levx).safeTransfer(msg.sender, pending);"
  says: "claim pays the streamed part to the recipient"
  for: [what]
- id: change
  source: "0x3b8109853b983fe60a4a0a2d03296f94f4c2c026"
  file: "contracts/LevxStreaming.sol"
  line: 62
  has: "function changeSigner(address _signer) external onlyOwner {"
  says: "the owner can only store another signer address"
  for: [justification, action]
- id: signer
  call: "0x3b8109853b983fe60a4a0a2d03296f94f4c2c026"
  fn: signer()(address)
  is: "0x5b8c253517b6bd003369173109693b01cb6841b5"
  says: "the stored signer"
  for: [what, evidence-2]
- id: signer-code
  code: "0x5b8c253517b6bd003369173109693b01cb6841b5"
  is: empty
  says: "the signer is an account without code"
  for: [evidence-2]
- id: owner
  call: "0x3b8109853b983fe60a4a0a2d03296f94f4c2c026"
  fn: owner()(address)
  is: "0x0903f8892c06a99bf1d68088fab597a0762e0bc8"
  says: "the owner, who adds distributions"
  for: [action, evidence-2, notes]
- id: threshold
  call: "0x0903f8892c06a99bf1d68088fab597a0762e0bc8"
  fn: getThreshold()(uint256)
  is: 3
  says: "the owner Safe needs three signatures"
  for: [notes]
- id: token
  call: "0x3b8109853b983fe60a4a0a2d03296f94f4c2c026"
  fn: levx()(address)
  is: "0xf474e526ade9ad2cc2b66ffce528b1a51b91fcdc"
  says: "the streamed token"
  for: [notes]
- id: balance
  call: "0xf474e526ade9ad2cc2b66ffce528b1a51b91fcdc"
  fn: balanceOf(address)(uint256)
  args: ["0x3b8109853b983fe60a4a0a2d03296f94f4c2c026"]
  is: 0
  says: "the contract holds no LEVX"
  for: [notes]
- id: no-add
  logs: "0x3b8109853b983fe60a4a0a2d03296f94f4c2c026"
  topic: "0x269c6df58377534b2dcae341686bf140c485388547224f47f1ae59a035cd43c6"
  from: 13740351
  count: 0
  says: "from its deployment to the block the contract emitted no Add, so no distribution exists and no stream can start"
  for: [what, justification, notes]
sources:
- who: "casparschwa:T-01a26d95-246f-7196-9e3e-daa632da0b73, Claude (Anthropic)"
  date: 2026-12-17
  by: ai-assisted
  verdict: reported
reviews:
- who: "skylenet:T-01a28275-d602-7285-b849-d9216feca6ba, GLM"
  date: 2026-12-17
  by: ai-assisted
  verdict: confirmed
  note: "tools/verify_card.py, another model, from --prepare: _parseAuthData recovers the signer with ECDSA, the full-life check reads no Add ever emitted, and the signer, owner and balance checks re-ran ok"
  claims: "3c0826023bef250ffb2ebfdf8ec7057187ee68271720b3aa2afa15f03eb297a8"
related:
- levxstreaming-3b810985-rotate-signer-before-migrating
---

## What happens

A stream for a non-Ethereum claimant starts on the signer's ECDSA signature over (id, amount) and pays whoever calls. A quantum attacker with that key starts one to itself and pulls the amount from the distribution's wallet. No distribution was ever added; the owner can add one.

## Evidence

- [start](https://etherscan.io/address/0x3b8109853b983fe60a4a0a2d03296f94f4c2c026#code) recovers signer over the leaf for non-Ethereum claims and sets msg.sender as recipient.
- [The signer](https://etherscan.io/address/0x5b8c253517b6bd003369173109693b01cb6841b5) 0x5b8c2535 has no code; the owner is a Safe that needs 3 signatures and adds distributions.

## Reviewer notes

### Mechanism

start(merkleRoot, proof, authData) (lines 86-112) needs a distribution added by the owner (add, line 73) and before its deadline. For AuthType.ETHEREUM the leaf is (msg.sender, amount); for the other type it is (id, amount), and _parseAuthData requires ECDSA.recover over that leaf to equal signer (line 137). The leaf must be in the Merkle root, but nothing ties it to the caller: msg.sender becomes the recipient (106) and the amount is pulled from the distribution's wallet (109). claim (141-150) pays the streamed part. changeSigner only stores another ECDSA address.

### Checks

- eth_getCode at block 26,641,000: 6,227 bytes
- EIP-1967, EIP-1822, beacon and ZeppelinOS slots empty; not an EIP-1167 clone
- not a proxy: no DELEGATECALL opcode and no upgradeTo, upgradeToAndCall or upgrade selector
- owner() at block 26,641,000: 0x0903f8892c06a99bf1d68088fab597a0762e0bc8
- Sourcify/Blockscout/Routescan for 0x3b8109853b983fe60a4a0a2d03296f94f4c2c026: verified, name LevxStreaming
- value at block 26,641,000: 0.00 ETH + 0 priced tokens = $0
- Block 26,641,000: signer 0x5b8c253517b6bd003369173109693b01cb6841b5 (no code), owner 0x0903f8892c06a99bf1d68088fab597a0762e0bc8 (threshold 3), token 0xf474e526ade9ad2cc2b66ffce528b1a51b91fcdc, 0 LEVX held.
- Dormant: a scan of the Add event over the contract's whole life (block 13,740,351 to 26,641,000) found none, so no distribution exists and the signed path cannot run until the owner adds one. The PQ-17 card for this address carries the same check at block 26,438,999.
- Ruled out: an ERC-1271 or other scheme; ECDSA only.

### History

- 2026-12-17: scaffolded by tools/new_finding.py at block 26641000.
- 2026-12-17: judgment written for discover task #3233 by casparschwa's agent.
- 2026-12-17: confirmed; the dormant state re-read at the later block (task #3245).

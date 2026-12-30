Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798613202;
	b=TziBTTMVWZR4+gdH4TZC2eqiy0qTQq9xOm9fBRDgrCgd/WpiOPuJ/liKeQq/EC2oRr6Y
	 0ieq2dMEasbh9E9OMlGRc0Y52XPvv3GLudIU02fWo6wqFMZIffZFDM4pTg4YffpzTI4uT
	 pdFxpX6FOZxjeuafgnz7zHjU5k8oqWDkH2ZZ5ojswVb2YdjHevFZn8WAifOMF1hsK2QwQ
	 d50Mz3OsgnMGOYXQ7zj3cMhIT8/jcUBswdcTZF1Hqj2Orpqq//KDMQBOMucZLDwv6cBFF
	 lSKu8QOoXUr9V9lUSZhXkScuceS4Fs2Kre4W/Exgs5RzyERX6DEa34xeagF74LojuVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798613202;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=AD4yYsDwBFsZSzQMZJlrTseYWEtQ8z9gCSy6r9F6tD0=;
	b=zpo2TsNkt3wt6zTmE/LB+AC3QwTdZzrN0alMQijsZTd6PUlFKzZ1E7jkEL3YUiDiZs84
	 QpwkeyslRCV40uhbPP4hleMnpK5OyP1TfnZ7MCnfunmVS0ekhF+BsGaf5Gp6+KzmXKa0w
	 C07Dhi6Guihe2BC4/f/zQKRVTSLjqjLlbupdquTPMQFNpzlevpShAguCs7MswaQXHahR4
	 qDO2gFrC3Y2Yyc526EXG5mNt5hV994Nfx65LHXlDg38DubzwGgN1kgwJYuFiDWbgp5W/Y
	 u9saaMPhdxWGNTovlRJBxcgJqDKZjDlJY2A4lGqLqckLoxF8Lijp/jJpOF0XR1D6cWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=sifive.com;
	spf=pass smtp.mailfrom=sifive.com;
	dkim=pass header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=mtQPNBmb;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 001DC606A682
	for <sashiko-reviews@lists.linux.dev>; Wed, 30 Dec 2026 06:46:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 001DC606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=sifive.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=sifive.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=sifive.com header.i=@sifive.com header.a=rsa-sha256 header.s=google header.b=mtQPNBmb
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso2742011a12.3
        for <sashiko-reviews@lists.linux.dev>; Tue, 29 Dec 2026 22:46:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=sifive.com; s=google; t=1798613201; x=1799218001; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=AD4yYsDwBFsZSzQMZJlrTseYWEtQ8z9gCSy6r9F6tD0=;
        b=mtQPNBmb8U82E6AchDa0kdgLlVWLQZvQG8BFEfGnhQ4+rPCps1bDxvH3OdqoSr5Mp/
         K+CFqFvGFBqx9iaTcqADm8dDWSY28gT8GTnhwvsJknj6chQTOOkbEi95N9Pfnx2/Zh/r
         QqzaMVhwXquxcFayHyTJiCNX+RczY5TkRYPCjYyqgn8cViFds0KRrcBaiYhkk2lLHgSF
         S657Z0Wwr7AP5VBFI6Y7YYF4k9zb9zjdVvOkuMMHDlwcL7BkGriFIfcCD+m8NZPksgrB
         sxOqM68qkx02TTLu3Q1KVrWPHDfP9do6BNwBsg5NOJyiq8gUgfvX6BWzd4fPAVCA5vPo
         qV/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798613201; x=1799218001;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AD4yYsDwBFsZSzQMZJlrTseYWEtQ8z9gCSy6r9F6tD0=;
        b=QPmZCttoNrTyHYS+4LFoGV/mhXs43eZ+W5MOyFjPLz++GT4itOdtOfc8kFQ5d1Ok78
         Dja10VLhAQDgf/Qv01sL230mXeAINEw5Pqp3u3sAgoaErCthNsDQD2RGGeKsUU8V5Iya
         u4HA2TRCbWDm84UAe56L6XC8G2b3Vxj8Sdksc2vxhHsuaEctkGI44MNTt985xuv+S1Jp
         BN+0oq/7oyHN0qHaJI+KjRFuiJ5tfz/r+o1cSiTWFV48JZvzWH9LmCr+ftnw/IQN8hTI
         6jBtJvBNVVN/lmpfAUvUoIHcjO8+Xw56/qsjrymcoiGxnvPulQXCCWuAlZMcGw1NFLqz
         /giA==
X-Gm-Message-State: AB4q+uG5kssApwBYUaovccmIq/VqDST8VvjyUKmQSLhHYcL9tQNy1Zns
	A9CvSJWL1tFxGWB5rHw+G2szeCFxtq1A64rpdq2ThgKpUzXTYsSTQddK7J0coedCuQ+YARlIUrg
	6J0uzALgp8JhIY7coA+gyhjqPr0kgAU/yCSFJ5spUs83KsUbF6g3wq0MsmELBKI29Q9Uz72EfrH
	IX/k5pWbCHa4T9X4CMJG+laLiA10L2VMozS3oth/b/GMvaqJK3XOCrzvNe
X-Gm-Gg: AZFdTZfx8Z0dV4l0Ex0xFWG8K6leC+TRRdLgpPx9P8ZJdM0BUndmjSA4CaURYbsVLuh
	8MAbqT21EeXMQe4Zy4FK+mZXULDh83YPr/d1gAJr4dy97RkcIEqmqA2mCoHzhSi65qMYBRVjM0Y
	SjBMGs+YBOYVk+iQYTD/ock5EMkJHEAEKve4F8vqAFUcRZHDZkV1rSFnwnC75P36lA+i6qNM+hs
	lrGMs75CaBQwXR11UGNN+nEItVOvxdqdlSPFLzTeA3rUu6az6Dkb3koBNInzvgHAj6AJaZO43ho
	toUBwMgfhhJ+Uo8aPvjwsLQzPM9I3uy/cbrEWECORfBdAHEHjEsNEE6An+hCKH6ly7oK0+4K1dv
	1fYlLIELTcJoMfJjuIfbMvKxxHWA+qFiumXtC2ze183vrSMss2DUWPuyn4mHWKLcSsRM4jQWybB
	6DPk7+/lFvo+V00O5/STdse8mMh34cSvKfyiee5moxIqbWOeEBpQFp74DVfjtazFSd/RVaKUFp/
	1V2xBNY51l3CTSm5RX2/tlyW7OjOUaptMLQXTirUbZFwqTfJWlrn1G+q5CHm/gQqGsG+LPNzq66
	6OrVOY+2wMdbgTD8aGQcciA2WCr6Zb0eZT/yJUIqu1iZHFZKesxlbPb9DOHGcNTifY89tw==
X-Received: by 2002:a17:90a:6c90:b0:3bb:bc5b:a344 with SMTP id 98e67ed59e1d1-3bbbc6ae7d3mr13298647a91.44.1798613201044;
        Tue, 29 Dec 2026 22:46:41 -0800 (PST)
Received: from localhost ([136.226.240.189])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbd5be0efcsm41333303a91.11.2026.12.29.22.46.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 22:46:40 -0800 (PST)
From: Yu-Chien Peter Lin <peter.lin@sifive.com>
To: sashiko-reviews@lists.linux.dev
Cc: sashiko-bot@kernel.org,
	devicetree@vger.kernel.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	samuel.holland@sifive.com,
	jim.shu@sifive.com,
	zong.li@sifive.com,
	greentime.hu@sifive.com,
	robin.randhawa@sifive.com,
	raymond.mao@riscstar.com
Subject: Re: [PATCH] dt-bindings: access-controllers: Add SiFive WorldGuard Checker
Date: Wed, 30 Dec 2026 14:46:38 +0800
Message-Id: <20261230064638.4144215-1-peter.lin@sifive.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <sashiko-outbox-258551@kernel.org>
References: <sashiko-outbox-258551@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Below are my responses and planned updates for v2.

> [Severity: Medium]
> Can the 0xFFFFFFFF sentinel in #access-controller-cells actually guarantee
> that no access is granted?
>
> Because wgChecker matches by address range, omitting a partition only
> denies access if an unspecified catch-all deny policy is active and no
> other partition overlaps the consumer.  Standard DT marks inaccessible
> devices with status = "disabled" or omits the node instead.

Agreed on the 0xFFFFFFFF sentinel. In v2 I will remove the sentinel and
change #access-controller-cells to 0 so all partition child nodes under a
wgChecker are active and enforced by the provider, with non-overlapping
address ranges.

I will also document the default violation reporting and lock properties
(sifive,bus-error-on, sifive,interrupt-on, sifive,lock) directly on the
wgChecker node so the catch-all policy is explicit.

> In addition, sifive,wg-region manually splits 64-bit base and size into a
> four-cell uint32-array instead of using standard DT address/size encoding
> or uint64-array, and duplicates a peripheral consumer's reg without
> defining mismatch or overlap handling.

wgChecker is not a bus container (a single memory region can sit behind
multiple wgCheckers on different ingress paths), so ranges does not apply;
and the protected address range is not a register block belonging to the
wgChecker itself, so it is kept out of reg. Keeping a 4-cell
<base_hi base_lo size_hi size_lo> uint32-array follows the usual 64-bit DT
<hi lo> cell convention without requiring /bits/ 64 in DTS, while
uniformly covering 34-bit physical addresses on RV32 and 64-bit physical
addresses on RV64.

In other words: sifive,wg-region is not a 1:1 duplication of a consumer's
reg:
- A single memory node is commonly split into multiple partitions for
  different worlds.
- Conversely, one partition may cover multiple adjacent MMIO peripherals,
  or a device with separate MMIO domains (e.g., APLIC M-mode and S-mode
  domains) may need distinct partitions with different world permissions.

> Finally, reg allows an arbitrary 32-bit partition ID while sibling
> properties configure hardware checker slots, without specifying whether
> reg maps 1:1 to a hardware slot index, how overlapping regions are
> prioritized, or how the default catch-all slot is configured.

In v2:
- Because #access-controller-cells is now 0 and there is no runtime
  partition-ID lookup, I will drop #address-cells, #size-cells, and
  partition reg altogether, using named child nodes matching
  ^partition-[a-z0-9-]+$ instead. This removes the unused numeric ID and
  avoids any ambiguity about mapping to hardware slot indices (the trusted
  agent allocates hardware slots for each partition).
- Partition address ranges within a wgChecker are required to be
  non-overlapping, so no overlap prioritization is needed.
- Default catch-all violation reporting and lock configuration are
  described on the parent wgChecker node via sifive,bus-error-on,
  sifive,interrupt-on, and sifive,lock.

> [Severity: Medium]
> Should M-mode firmware security policy and raw hardware register bitfields
> be encoded in the Devicetree binding?
>
> The partition child nodes embed software-chosen policy as raw register
> values: arbitrary DRAM splits, a 64-bit WID permission bitmap in
> sifive,slot-permissions, and hardware slot control bits (bus error,
> interrupt reporting, and slot lock) in sifive,slot-config.

Agreed on avoiding raw hardware register bitfields. In v2 I will replace
sifive,slot-permissions with semantic uint32-array properties
(sifive,read-worlds and sifive,write-worlds) and replace sifive,slot-config
with semantic properties (sifive,bus-error-on, sifive,interrupt-on, and
sifive,lock).

> Existing access-controllers provider bindings in the tree (such as
> st,stm32-etzpc.yaml, st,stm32mp25-rifsc.yaml, and fsl,imx8mp-aipstz.yaml)
> do not embed firewall policy tables, permission bitmaps, or lock register
> bits as DT child nodes.

Unlike those bindings which only describe the Linux-visible side of a
peripheral firewall, this binding is consumed by the trusted agent
(holding the trusted WID) — e.g., M-mode firmware such as OpenSBI, and
possibly other DT-based trusted S-mode OSes — to configure static
boot-time hardware partitioning on Worlds-capable platforms. Having the
partition schema here allows the complete platform DT to be validated
with dt-schema in one place.

> Indexing sifive,slot-permissions directly by numeric WID also freezes a
> WID-based DT ABI before any RISC-V Worlds or WID bindings exist under
> Documentation/devicetree/bindings/riscv/, risking an incompatible ABI
> once those bindings are defined.

World IDs 0..31 are the 5-bit numeric IDs carried on the interconnect and
matched directly by SiFive wgChecker v2 hardware. Referencing those
numeric WIDs in sifive,read-worlds and sifive,write-worlds reflects the
wgChecker hardware interface itself and does not depend on how future
RISC-V ISA DT bindings represent Worlds extensions on CPU nodes.

For the preview, the next version of wgChecker node will be:

  serial@c0000 {
      compatible = "ns16550a";
      reg = <0xc0000 0x1000>;
      interrupts = <10 4>;
      access-controllers = <&wgchecker0>;
  };

  wgchecker0: access-controller@c1000 {
      compatible = "qemu,wgchecker2", "sifive,wgchecker2";
      reg = <0xc1000 0x1000>;
      #access-controller-cells = <0>;
      interrupts = <80 4>;
      sifive,bus-error-on = "read", "write";
      sifive,interrupt-on = "read", "write";
      sifive,lock;

      partition-uart {
          sifive,wg-region = <0x0 0x000c0000 0x0 0x00001000>;
          sifive,read-worlds = <0 3>;
          sifive,write-worlds = <0 3>;
          sifive,bus-error-on = "read", "write";
          sifive,interrupt-on = "read", "write";
          sifive,lock;
      };
  };

Thanks,
Peter

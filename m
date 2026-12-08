Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796739674;
	b=IZuDnO0IBze5j1Gath8xsAp000iV3yrkRuKB7p8xJGRfjSW0cCm9qnqy5J3vWj5HU3Xq
	 /AnfAXLPw5ebgTm39/Mj1CxzqdZfVwdaBTnV+763AVeLzkA6+FfEOY+RS9EygHMfx1l0V
	 LO0mhGx/IDRK0e5YfnJJbTheVGaxWe/BrlNkyxFvnZ9Zty4I4F2i0rHL0wHLbD6hRa61U
	 bOU5/UrSsAiJIQlVEJ1w4YZUjWKznXlaXZWm22zP9EY6FboMkAo0m4ri1ZNQFPaetiUGd
	 U7RfZNPxkHw1WvV74hlvlSF2C5Fei3THn6pw07X4UFivVulFmAwjWs1H9CR/4EuADjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796739674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Subject:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:Cc:
	 In-Reply-To:References;
	bh=7RaRaH4WqfalzzV1NxXej4vJeJLeWV5zlwgh/P4degY=;
	b=aE4avsWCXkrYH2W1eH61rreQZCL0HCSe3T5HfLx0xyZD4AsBKbkjZRNucwPfuv0JciEW
	 v10jceh9dhEknFL5jXyNOWDp3H0HYUq/9TYUqcvjGmxPyVq7CvFegeWpsuSxD2ZFvIhPY
	 qb+ZXrQO4guzta2dBfqOr3jww0wW9uKPguPojYXjwcDJ8jK+EuhW48cilLZuYyGEd6gMU
	 7GSOH9A2H3MvghAdEGlk/WzEiSNPw09362oV5Eu6Pu2N9RzKZUTMOzErHZrMcO40HGgZS
	 zpANs7DH28ONFSWlP2vG8pXZQjr+NGevnDpj1cGfoWkqDaWSnUp415UgBcBND2VXq7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECv78k16;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E88F9606A31D
	for <sashiko-reviews@lists.linux.dev>; Tue,  8 Dec 2026 14:21:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E88F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ECv78k16
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c521de65d01so161412166b.1
        for <sashiko-reviews@lists.linux.dev>; Tue, 08 Dec 2026 06:21:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796739672; x=1797344472; darn=lists.linux.dev;
        h=references:in-reply-to:cc:content-transfer-encoding:content-type
         :mime-version:message-id:date:subject:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=7RaRaH4WqfalzzV1NxXej4vJeJLeWV5zlwgh/P4degY=;
        b=ECv78k16GJj1JSY27/lXHtC2Fwx8bmNl7nP221WSnKuIyIYDrtF1K9qD4ga5O+6/D0
         MUHTPRa5Jo/zwo3iyqGdOu0Yah070tyGIaBgUANtkfpnWl7ZK3gmtPckOVO+kNFhOdyG
         GaTS+c2NbnnYfZtRquwZRVuh5rOySZGq3JgtvnxTd/d1i/EaDs+CSiZhOMRGWf2dpkAa
         9KarBWYTJ6N/ou1VaM0ZwTSKTNlvRkPjakz0dzEyK41IbSzy3PYRcDWDM9sNYCB3/lC1
         1cNaw/1Q68vfeGO/vdWFq7k+R/EhTGxoGp1K+yHM3W1/flysK8XTJPrTZSNA0op99SVO
         kIpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796739672; x=1797344472;
        h=references:in-reply-to:cc:content-transfer-encoding:content-type
         :mime-version:message-id:date:subject:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7RaRaH4WqfalzzV1NxXej4vJeJLeWV5zlwgh/P4degY=;
        b=yfMIJEZyOX334Kkc56OF/wwVDtG9iG/DqN+0MZ8YPJErQZD4XmPGftRHNt6hE/vh2r
         ZXu5kfxcBChjjbOFU4jgPKr/++apSn57PIBbopaNC2PSeU/4CvwHlVT9YhX002IDuh3e
         eezLDRVfK2UaQmYHGu0J/kEkm91BYU9TlQZLWQoQUjePFMdTs4DWD4nr4rDaw6Mv//o3
         wwYSZAYwL4uh/1Re9pevKKC4eRoRlHeyTLMCWWU67y/t4SR9OfCWcXrElxRNzPq4ciuP
         JnEgKnuuCIN9sF/eiEq/eOKuaWdRvwpmi5fMstXJMX3axWNUV4ugQqpz/DkkbywSg50N
         dRHQ==
X-Gm-Message-State: APuU4Z9RxBe21FFQQwM0PxIro/c5pXjGQzvdi2v9aWlVTjwgyo6d1FVK
	p1u5wE3gvMC7t+ODDJkzKMkZugBezkd7BQ8a4jNbqK3zo7KEzrhMJ8K1fVC7DKY4vso=
X-Gm-Gg: AZFdTZf6/0dxPoHOdxkZXF/sChY2WqiP7SosTfGQS2Lvn+h+LMS9ntdT/TpUrPVZrVH
	s7Z5gkmpKURORDCXoWyNz0fsjgpJl54behwrZrqPVquODAYXLz3juy7rZrzWj2BGVQJr03ZucqS
	SmYdM7ZPZhPx9zfxe2cQHNEeHieOczhIdnRyPQqR7ZuzOVSu1QcZnJHD+Y/Sj40/WDi/eGRoZbW
	B9avjTK+ILx9QfGESurBGe6BMGvuMWArygJXbRktDg2xxtT7YwkU3eGL2zEI/BBoHWsuv1yyztg
	nBikADIS3E90nb8DihUWmnE4i+3gyr6VxRVNVOGyMcYpAZDfGoNMd4wu+OJ6VcJlYEg5V5hRM2e
	koa9EVBteuSniwoQyTJtbU/4xKyBcOb04EvjTz/GJi0TrClKvKEeOgeKt3KuC/eovjXqkxHsTPq
	j23yxJckVYustbfdzJoraF3wG+m60J1H6/tl1GZ2LTOu3KJVD6ls+vsUtlezfW18Vw/0CFvGSPe
	9mqyfJZQhp1Q9oNNlt5t9uWhSEnWOXnC6axGVmq7wk3HD1XVP+TK4K1wY52mcGqnsD/3mIzPD26
	xWbdaM5+BFdMxe72poIE
X-Received: by 2002:a17:906:c109:b0:c52:4eb6:3a7b with SMTP id a640c23a62f3a-c52624d33camr891736466b.24.1796739672122;
        Tue, 08 Dec 2026 06:21:12 -0800 (PST)
Received: from gmail.com ([79.137.174.228])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c556503e637sm176545466b.14.2026.12.08.06.21.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 08 Dec 2026 06:21:11 -0800 (PST)
From: Alexander Lopintsev <cldlss@gmail.com>
To: sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH net v2] iavf: restore queues after failed VF reset
Date: Tue, 08 Dec 2026 17:20:58 +0300
Message-ID: <179673965847.30703.13645377816078953379.iavf-reply@gmail.com>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Cc: intel-wired-lan@lists.osuosl.org
In-Reply-To: <sashiko-outbox-253743@kernel.org>
References: <179655097810.61544.14647861531102693295.iavf-v2@gmail.com> <sashiko-outbox-253743@kernel.org>

Thank you for the review. I have prepared v3 with the following changes.

Retained current filters now get their primary type from the current
hardware MAC. Recovery preserves pending deletes and replays pending
additions without rearming acknowledged entries, avoiding the ICE quota
check on redundant ADDs. Locally unsent ADD batches remain pending
across later ACKs; pending-delete entries are excluded from ADD
requests.

Queue restart waits for GET_CONFIG and extended-capability negotiation.
The DOWN watchdog checks device presence and reset/communication state
before scheduling recovery. Statistics requests may pass these gates so
monitoring cannot indefinitely block queue recovery.

On persistent queue-start failures, automatic retries remain enabled at
the existing idle watchdog interval. I rate-limited the restart and ADD
send error messages and paced failed split-batch ADD retries through
that idle delay. This does not impose a retry cap or exponential
backoff: allocation/IRQ failures can still cause periodic work under
RTNL. I kept automatic recovery rather than permanently stopping after a
fixed count.

The shared start path also leaves partial IRQ unwind to the request
helper, skips unused vectors, and detaches acquired vectors' NAPI IRQ
metadata before freeing them. This avoids duplicate IRQ frees and stale
affinity restoration on retry. Early probe failures avoid address-list
locking, and resume publishes reset intent under the existing locks.

Final driver-only allmodconfig and allyesconfig builds passed with W=1
and -Werror on changed objects, without driver warnings. The final
native net kernel was not fully relinked or booted. The ASan/UBSan
checks cover 63 MAC/retry cases, 10 finish-config cases, and two
source-extracted regressions that pass on baseline, fail on an
intermediate draft, and pass after the corrections. Their bounded stubs
do not test live IRQ/DMA/concurrency.

A matching Ubuntu 7.0.0-38-generic backport passed a hardware A/B on 8
December: after one post-reset init_adminq() -53, v3 recovered carrier
and IPv6 with IFF_UP preserved; baseline had no carrier throughout the
30-second observation. Normal ring-resize resets passed on both. This
backport retains its older void/asynchronous ADD transport semantics.
The new MAC/IRQ regression cases were tested locally, not injected into
hardware. The original PF reset trigger remains unknown.

A follow-up check about 63 minutes after the A/B completion confirmed
that the same clean module remained loaded, carrier was up and RX/TX
counters were increasing. Error/drop counters were zero, and the kernel
journal had no new entries since A/B completion. This was a follow-up
snapshot and journal check, not continuous availability testing.

The v3 patch and validation record are available here:
https://github.com/alopintsev/iavf-recovery/tree/main/patches/v3
https://github.com/alopintsev/iavf-recovery/blob/main/docs/validation-v3.md

Developed with AI assistance (Codex).

Alexander

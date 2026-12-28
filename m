Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480338;
	b=K2Qig6qqxr6n+f2bFGm/ilK4vpYdzt1NeiOtEgkdQsJY7+eXVXnhgkpKH/yPPUuNpKlc
	 C/HFRpaLbuwy5nRBdJywbkxG/MgGVZ4AN7JIJe6A9II9ghuyS15R5OZKc5Sz8LzlJPdf1
	 Wk60ZiBiOkev1GoGv+87/bRHsWg3sYHllMOgPZMG/wO//MbV/QYevFylyoQIKyG7DH5Rj
	 fPvsLbyfHKCOh1evy5TaIPzm1rwY1eqIru/anOrghpNrr5zmP+vfJRK9Dh3Abq0jhd5U3
	 XsObTe7982kuenY1Mgdr42XP2dzDLaL7NfQGDM9qAH45H2ArGGslC3CeSby0Ibs8rTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480338;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Type;
	bh=UjIN3DS4jyeJBZXqlFxmyn3M53H92InRn37FEQ6n3cY=;
	b=p7/ed43lpptcVaRshhVgAEmnQorsPpfChYaZNf+JK96obSBXoaiU+g+glRnqeTB+Idw4
	 S4K9Cz7VnzmLn8PYiIJw2bOOTJChhWwB7DzFIteS6WrsFknuIBa9COLXv4ZOcR6C6rjE9
	 fDapsNxgAlD+PwyqLWJtHLbnClmkP+3vwq2eCAkphhAT4k20HILpSgVnUzW015+y5GBgb
	 xpqYSg7QU5LHu8+dSJPeOXUW/Ul6aY8vk2nti6j6ZeMrhd9lTj13dJOaVCumabWWrNLMo
	 zaAGBKRJyxs175JHW20yL3T5uUwQkXwJiyFJm8wYEuLa5PC7qXuoqiuVcbQQYpCYIKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JwIxDfHf;
	arc=none smtp.remote-ip=170.10.133.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B812606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 17:52:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B812606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=JwIxDfHf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1798480336;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=UjIN3DS4jyeJBZXqlFxmyn3M53H92InRn37FEQ6n3cY=;
	b=JwIxDfHfRzg6EchIh4BKoYY40jylkicF0uuNo+CodD3iuJ5HoBS8W7TEM9WKBX0nBF59Dp
	NqEZgplhOC95pGM+TN/AZCyfDeV1WQfIB+qel5vGmgyzhLQKASbXlyUMvcYqSF9HjjLQa1
	iucAeeTNFEnb1WUK2F5Y5lR+QB1nO7M=
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-178-Bdw8DExJNSW38TFl5XKJIA-1; Mon, 28 Dec 2026 17:52:14 +0000
X-MC-Unique: Bdw8DExJNSW38TFl5XKJIA-1
X-Mimecast-MFC-AGG-ID: Bdw8DExJNSW38TFl5XKJIA_1798480333
Received: by mail-wm1-f72.google.com with SMTP id 5b1f17b1804b1-4bd8f9a9742so25834735e9.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 09:52:14 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480333; x=1799085133;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=UjIN3DS4jyeJBZXqlFxmyn3M53H92InRn37FEQ6n3cY=;
        b=xwrCnYKFS9zQOS7/9AaXlnp9oIKLbjo813qeZ9nf7CPjnYG5zcEoHYi1IEHE/M7Ok0
         bLdJK4MxcUbNzQ2pS8fqCFwioxVs9e++/3DHqJzM4yJu5bMqpvwrB02JUKZCw0pzLLro
         38YfIR/AqXCyzf7TeZEC9xnCBbLjXSXqmgcFdsLLYgSTXuxrMydmi+7MJjFjk5F2o/kO
         0caRQ59CqNUwW5EHWrEwwrpmlgp831a8qPHoUu49uRbG76kD7bzpTJtSFbjsQJPxZ8kQ
         7toApdz5fUSPj0a7gsGt1vJMe7/QI/hQFUhtkU1lj0cxubuNSker8uKTZMQI8/u0gPhF
         9eFw==
X-Forwarded-Encrypted: i=1; AL+hErEb1MSqEMCW8iC+A5oNEzk8/yYQIKk5kIYvpVAE6tCxFnecc7YndhiXDv32o4QJ/7X9yRmO5CPNd/2eTjvBQ3o=@lists.linux.dev
X-Gm-Message-State: AB4q+uFps7AOYHrbDxQP/m6KfVYdrS3M7DSeGdDMmedqwoZChjGVzv9d
	Dmy/owDKZC4g/FjE4JWcSrE9if3ZKmcGHoYsDONMCJd1j+3YKzyOJL0x5lpFTLWhizFVBwClalf
	MKw8dcnlNo4PNReJdYW4IqwWHU2LmRMvTR1v+WJG9KKWwFJ3Xz9mNHapRBoQmaPHhmRXDcpKLVf
	VCQRtJ+jxFOdYMoxlgp6NvbXrThhPFnys3vGsCywDpgbtWciUmHcl8Ag==
X-Gm-Gg: AZFdTZeluiaevHH+8OVtSr4llD6x8pvIyYJpW9SBb0D1yXH+Oa+iaxjSGfo8M5mmVH1
	EiboW8i8U2JR4KeWR8Lnb0NCMua5OU44V+kDW70LGpSwyHgCU/0YwTsh2wvwfYFoK2G9krFqpyv
	KHkXoq/fsnqIEK54knQUrL2e5gyA4jHLYuymOD26ckRnOXB66u4Cw5B3shz1NA+8Jf+kwShrlRH
	D4qTlKXnTtd+yGW3pcFMfuu4ujamxEFpg1PcthLc5RPC2jNRvaU63Js3sKE3obr0U0Ve2J4sZPw
	F5LR0Ii208vLWxsWP89hACGykw0tPFHL7WpsQVsB7rCNSko5OqW4fTiZpcgYxsK8xOEoTlUT8Wh
	ocKhUlrfHkuM4Vw/YL4xmnKPVERXKM4bGTe0XuXxCvtqv40mdNZI6llyCuYb7dHBF+Zz/hC0Fs/
	8243PXdAdkxxuyz8Nu1kQfXQ==
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr329075225e9.4.1798480333038;
        Mon, 28 Dec 2026 09:52:13 -0800 (PST)
X-Received: by 2002:a05:600c:3489:b0:4bd:99cb:5dbc with SMTP id 5b1f17b1804b1-4bdcf85be6dmr329075045e9.4.1798480332688;
        Mon, 28 Dec 2026 09:52:12 -0800 (PST)
Received: from vkuznets-thinkpadx1carbongen12.rmtcz.csb ([91.219.240.17])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb7f9889fsm566379855e9.1.2026.12.28.09.52.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:52:11 -0800 (PST)
From: Vitaly Kuznetsov <vkuznets@redhat.com>
To: Kyungjae Lee <holyting07@gmail.com>
Cc: kvm@vger.kernel.org, sashiko-reviews@lists.linux.dev
Subject: Re: [PATCH] KVM: x86: Don't write SynIC messages into SMRAM
In-Reply-To: <sashiko-outbox-287211@kernel.org>
References: <20261224104541.2811846-1-holyting07@gmail.com>
 <sashiko-outbox-287211@kernel.org>
Date: Mon, 28 Dec 2026 18:52:11 +0100
Message-ID: <kupy099i984.fsf@vkuznets-thinkpadx1carbongen12.rmtcz.csb>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Ipq2h012VLpERzGklvOQiEYKARF6rrwJBhWUJLYg-Fk_1798480333
X-Mimecast-Originator: redhat.com
Content-Type: multipart/mixed; boundary="=-=-="

--=-=-=
Content-Type: text/plain

sashiko-bot@kernel.org writes:

> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] KVM: x86: VM-wide last_used_slot contention in
>   synic_deliver_msg()
> --
>
> commit 8d30636f04918a2f137154370bd0651c291bc922
> Author: Kyungjae Lee <holyting07@gmail.com>
>
> KVM: x86: Don't write SynIC messages into SMRAM
>
> This commit changes synic_deliver_msg() to access the SynIC message page with
> kvm_read_guest_page() and kvm_write_guest_page() instead of the vCPU-scoped
> variants so messages go to the default address space rather than SMRAM when a
> timer expires in SMM.
>
>> diff --git a/arch/x86/kvm/hyperv.c b/arch/x86/kvm/hyperv.c
>> index eaa44b68dcc58..b4e7d497db32d 100644
>> --- a/arch/x86/kvm/hyperv.c
>> +++ b/arch/x86/kvm/hyperv.c
>
> [ ... ]
>
>> @@ -790,11 +790,15 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_synic *synic, u32 sint,
>>  	 * .msg_pending before checking .message_type.  However, this function
>>  	 * is only called in vcpu context so the entire update is atomic from
>>  	 * guest POV and thus the exact order here doesn't matter.
>> +	 *
>> +	 * The message page belongs to the OS.  Don't use the vCPU's current
>> +	 * address space, the timer may expire while the vCPU is in SMM and
>> +	 * the message must not end up in SMRAM.
>>  	 */
>> -	r = kvm_vcpu_read_guest_page(vcpu, msg_page_gfn, &hv_hdr.message_type,
>> -				     msg_off + offsetof(struct hv_message,
>> -							header.message_type),
>> -				     sizeof(hv_hdr.message_type));
>> +	r = kvm_read_guest_page(kvm, msg_page_gfn, &hv_hdr.message_type,
>> +				msg_off + offsetof(struct hv_message,
>> +						   header.message_type),
>> +				sizeof(hv_hdr.message_type));
>>  	if (r < 0)
>>  		return r;
>>  
>> @@ -805,20 +809,20 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_synic *synic, u32 sint,
>>  		hv_hdr.message_flags.asu8 = 0;
>>  		hv_hdr.message_flags.msg_pending = 1;
>>  
>> -		r = kvm_vcpu_write_guest_page(vcpu, msg_page_gfn,
>> -					      &hv_hdr.message_flags,
>> -					      msg_off +
>> -					      offsetof(struct hv_message,
>> -						       header.message_flags),
>> -					      sizeof(hv_hdr.message_flags));
>> +		r = kvm_write_guest_page(kvm, msg_page_gfn,
>> +					 &hv_hdr.message_flags,
>> +					 msg_off +
>> +					 offsetof(struct hv_message,
>> +						  header.message_flags),
>> +					 sizeof(hv_hdr.message_flags));
>>  		if (r < 0)
>>  			return r;
>>  		return -EAGAIN;
>>  	}
>>  
>> -	r = kvm_vcpu_write_guest_page(vcpu, msg_page_gfn, src_msg, msg_off,
>> -				      sizeof(src_msg->header) +
>> -				      src_msg->header.payload_size);
>> +	r = kvm_write_guest_page(kvm, msg_page_gfn, src_msg, msg_off,
>> +				 sizeof(src_msg->header) +
>> +				 src_msg->header.payload_size);
>
> [Severity: Medium]
> Does switching to kvm_read_guest_page() and kvm_write_guest_page() introduce
> VM-wide cacheline contention on slots->last_used_slot?
>
> Previously, kvm_vcpu_{read,write}_guest_page() used kvm_vcpu_gfn_to_memslot(),
> which caches in vcpu->last_used_slot and avoids mutating the VM-wide
> slots->last_used_slot.  The VM-wide helpers call gfn_to_memslot() twice per
> message, writing slots->last_used_slot on every miss.
>
> In multi-vCPU guests using message-mode Hyper-V synthetic timers whose SynIC
> message pages span multiple RAM memslots, this bounces the struct kvm_memslots
> cacheline shared with slots->generation and slots->gfn_tree across CPUs,
> degrading concurrent memslot lookups on all vCPUs.
>
> Using a per-vCPU gfn_to_hva_cache (as record_steal_time() and
> apf_put_user_notpresent() do), or looking up address space 0 via
> search_memslots() without updating slots->last_used_slot, would avoid SMRAM
> without causing this contention.

I can't say how big of a problem the contention is but I guess we can
use cached access instead (like how we do async PF or VP assist). Very
lightly tested (and, obviously, AI-generated) patch attached.

-- 
Vitaly


--=-=-=
Content-Type: text/x-patch
Content-Disposition: inline;
 filename=0001-KVM-x86-hyperv-Limit-stimers-to-the-regular-address-.patch

From c5bbcaf41e2c7e49664c451c2b874785481cecc0 Mon Sep 17 00:00:00 2001
From: Vitaly Kuznetsov <vkuznets@redhat.com>
Date: Mon, 28 Dec 2026 18:47:26 +0100
Subject: [PATCH] KVM: x86/hyperv: Limit stimers to the regular address space
Content-Type: text/plain

Signed-off-by: Vitaly Kuznetsov <vkuznets@redhat.com>
---
 arch/x86/kvm/hyperv.c | 36 ++++++++++++++++++++----------------
 arch/x86/kvm/hyperv.h |  1 +
 2 files changed, 21 insertions(+), 16 deletions(-)

diff --git a/arch/x86/kvm/hyperv.c b/arch/x86/kvm/hyperv.c
index eaa44b68dcc5..60369556fe3a 100644
--- a/arch/x86/kvm/hyperv.c
+++ b/arch/x86/kvm/hyperv.c
@@ -308,6 +308,10 @@ static int synic_set_msr(struct kvm_vcpu_hv_synic *synic,
 				break;
 			}
 		synic->msg_page = data;
+		/* Note: kvm_gfn_to_hva_cache_init() always uses non-SMM address space */
+		if (data & HV_SYNIC_SIMP_ENABLE)
+			kvm_gfn_to_hva_cache_init(vcpu->kvm, &synic->msg_page_hc,
+						  data & PAGE_MASK, PAGE_SIZE);
 		if (!host)
 			synic_exit(synic, msr);
 		break;
@@ -775,26 +779,25 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_synic *synic, u32 sint,
 			     struct hv_message *src_msg, bool no_retry)
 {
 	struct kvm_vcpu *vcpu = hv_synic_to_vcpu(synic);
+	struct gfn_to_hva_cache *msg_page_hc = &synic->msg_page_hc;
 	int msg_off = offsetof(struct hv_message_page, sint_message[sint]);
-	gfn_t msg_page_gfn;
 	struct hv_message_header hv_hdr;
 	int r;
 
 	if (!(synic->msg_page & HV_SYNIC_SIMP_ENABLE))
 		return -ENOENT;
 
-	msg_page_gfn = synic->msg_page >> PAGE_SHIFT;
-
 	/*
 	 * Strictly following the spec-mandated ordering would assume setting
 	 * .msg_pending before checking .message_type.  However, this function
 	 * is only called in vcpu context so the entire update is atomic from
 	 * guest POV and thus the exact order here doesn't matter.
 	 */
-	r = kvm_vcpu_read_guest_page(vcpu, msg_page_gfn, &hv_hdr.message_type,
-				     msg_off + offsetof(struct hv_message,
-							header.message_type),
-				     sizeof(hv_hdr.message_type));
+	r = kvm_read_guest_offset_cached(vcpu->kvm, msg_page_hc,
+					 &hv_hdr.message_type,
+					 msg_off + offsetof(struct hv_message,
+							    header.message_type),
+					 sizeof(hv_hdr.message_type));
 	if (r < 0)
 		return r;
 
@@ -805,20 +808,21 @@ static int synic_deliver_msg(struct kvm_vcpu_hv_synic *synic, u32 sint,
 		hv_hdr.message_flags.asu8 = 0;
 		hv_hdr.message_flags.msg_pending = 1;
 
-		r = kvm_vcpu_write_guest_page(vcpu, msg_page_gfn,
-					      &hv_hdr.message_flags,
-					      msg_off +
-					      offsetof(struct hv_message,
-						       header.message_flags),
-					      sizeof(hv_hdr.message_flags));
+		r = kvm_write_guest_offset_cached(vcpu->kvm, msg_page_hc,
+						  &hv_hdr.message_flags,
+						  msg_off +
+						  offsetof(struct hv_message,
+							   header.message_flags),
+						  sizeof(hv_hdr.message_flags));
 		if (r < 0)
 			return r;
 		return -EAGAIN;
 	}
 
-	r = kvm_vcpu_write_guest_page(vcpu, msg_page_gfn, src_msg, msg_off,
-				      sizeof(src_msg->header) +
-				      src_msg->header.payload_size);
+	r = kvm_write_guest_offset_cached(vcpu->kvm, msg_page_hc, src_msg,
+					  msg_off,
+					  sizeof(src_msg->header) +
+					  src_msg->header.payload_size);
 	if (r < 0)
 		return r;
 
diff --git a/arch/x86/kvm/hyperv.h b/arch/x86/kvm/hyperv.h
index 622a6553e9ac..e967d7ea07e6 100644
--- a/arch/x86/kvm/hyperv.h
+++ b/arch/x86/kvm/hyperv.h
@@ -44,6 +44,7 @@ struct kvm_vcpu_hv_synic {
 	u64 version;
 	u64 control;
 	u64 msg_page;
+	struct gfn_to_hva_cache msg_page_hc;
 	u64 evt_page;
 	atomic64_t sint[HV_SYNIC_SINT_COUNT];
 	atomic_t sint_to_gsi[HV_SYNIC_SINT_COUNT];
-- 
2.98.0


--=-=-=--

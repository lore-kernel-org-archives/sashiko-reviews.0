Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797615990;
	b=tgye3NvA4LBx/7LnllJfenZIusUneleX2jff5llpL8LY9Hs4XHxBYlXQP+JZAWuH2UEQ
	 UUlk8xVak9YWtimzSrHFubm5EjdSEr0KA3RsNrLPVZoBmN0U/8fs68cVSdNfqP2QXDpfn
	 YKJlYPf1ogOd5EF3PFDlK2iZQIhcae/RGPQ+MOL8wu88SbTCwLoiRbiXqunU5pJGH6Djh
	 snYdIFntJeah+vlxVVUzQxWK78bAAo11zUp+01Q3HXVlYxdkPhCbcQVPO7o+5ukn0cyVL
	 r7v2qI/7uGptg30ytmVPOEPMoOuklN0j+WBvNzp5448tvrOg+wvFjaU8fwc7NHNg5hA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797615990;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=eJuNVwxEOLwG9WQ34qU6Upj05uxyc28I7e/9czn1XTI=;
	b=NHgez+W6u5xfMfAKXr3lPQWs+cHhqyPJg/r04NQ6VOc/UyZlBCSR5UgKyA7PAJlpkf0e
	 YzmTcmIexQhNRRubnSYpsQiqgldtvm5f8x1CeRmvut5fqU4sCk55n1htT601MElKnPDrC
	 6IiFxVlI6B+0N2D2bbFGDI2dP/3NwBU//JECGI92/GC6Hrh3cbYwiE2l7orgHoaciEK/0
	 x/E4S+Qn/3QRA4zul+t9zm1WcnWFquWTuuud5SEiHgNszsVH+5RltStVYdOdzduTyuufo
	 LcotfJsNoAsN+ZYwEpZ91PGH0+9pyMWwIc9WOnsRShh3D20PTFvO8JpFgp6fr66PAhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TrGeKxPc;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D435606A32E
	for <sashiko-reviews@lists.linux.dev>; Fri, 18 Dec 2026 17:46:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D435606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=TrGeKxPc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797615988;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=eJuNVwxEOLwG9WQ34qU6Upj05uxyc28I7e/9czn1XTI=;
	b=TrGeKxPc7l90TIy39k0ydFHvC47Fa5inaDnmZLCGN30z0yZQ0FQ7iWoGECNohObmMOe/U8
	+GefGAZQELldXuv6n6NjLnSNSBDAQn33sEHaOciN07JfLztXEIwL+y1j7SOZvAxjyHctzP
	kUWCErPvVKMVuwcaa6+inkH3KT+OITU=
Received: from mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-35-165-154-97.us-west-2.compute.amazonaws.com [35.165.154.97]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-339-6EcdRUs1Mdmv21G_fnzFlQ-1; Fri,
 18 Dec 2026 17:46:24 +0000
X-MC-Unique: 6EcdRUs1Mdmv21G_fnzFlQ-1
X-Mimecast-MFC-AGG-ID: 6EcdRUs1Mdmv21G_fnzFlQ_1797615983
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id A5F4F1800476;
	Fri, 18 Dec 2026 17:46:23 +0000 (UTC)
Received: from pbonzini-thinkpadx1carbon6th.rmtit.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP id 0E2AB1800BFE;
	Fri, 18 Dec 2026 17:46:21 +0000 (UTC)
From: Paolo Bonzini <pbonzini@redhat.com>
To: Sean Christopherson <seanjc@google.com>
Cc: sashiko-reviews@lists.linux.dev,
	kvm@vger.kernel.org
Subject: Re: [PATCH 5/5] KVM: x86: move asynchronous page fault handling to vcpu_enter_guest()
Date: Fri, 18 Dec 2026 18:46:20 +0100
Message-ID: <20261218174620.317341-1-pbonzini@redhat.com>
In-Reply-To: <avOp-gc3nU35Z7H-@seanjc-mac.roam.internal>
References: <20261105164531.313849-1-pbonzini@redhat.com> <20261105164531.313849-6-pbonzini@redhat.com> <sashiko-outbox-199646@kernel.org> <avOp-gc3nU35Z7H-@seanjc-mac.roam.internal>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: n5ujjyNtHpyktXkvkmGq6S_-tgleAcg8Fpg8U2_545I_1797615983
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

On Tue, 10 Nov 2026 15:34:18 -0800, Sean Christopherson wrote:
> On Thu, Nov 05, 2026, sashiko-bot@kernel.org wrote:
>> Previously, kvm_handle_host_apf_irqoff() checked the boolean return value of
>> kvm_async_pf_queue_task() directly instead of testing host_apf_node.token != 0.
>
> And on a related topic, can't exit_fastpath be set to HANDLED at this point?
> I.e. why is it not this?  I feel like I'm missing something.
>
> 	if (exit_fastpath == EXIT_FASTPATH_APF) {
> 		kvm_handle_pv_async_pf(&host_apf_node);
> 		exit_fastpath = EXIT_FASTPATH_EXIT_HANDLED;
> 	}

That's possible but I had to avoid reflecting the vmexit.  I think
that can be considered a preexisting latent bug, so I can do

-               if (nested_vmx_reflect_vmexit(vcpu))
+               if (exit_fastpath == EXIT_FASTPATH_NONE && nested_vmx_reflect_vmexit(vcpu))

and

-       if (is_guest_mode(vcpu)) {
+       if (is_guest_mode(vcpu) && exit_fastpath == EXIT_FASTPATH_NONE) {
                int vmexit;
 
                trace_kvm_nested_vmexit(vcpu, KVM_ISA_SVM);
 
Paolo


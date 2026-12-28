Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798486277;
	b=3QazveTdA8dtQDarPpP9EjGSSkMvWNaaDGaYEBtNV+HUlv4xIzNC9D029nWeYr98JLAR
	 qYJa6zoaU00ziP6SFTalEGOQCkYXgsWKdITXAFhkbfu7cXj+wTFpXxKPJYIICOebWNtxh
	 //PBip+Gb9AAkuQMD88bSM1NeOBS4eWqQs31EOH2tEwTKQ3aQUDbDnqG/QFF7dnWK9wgT
	 jZ2Fc10kAoaW8fm5J465FMxY533eYc+v4p7KD3FKUSv6Su0mzN7qpUr9kiBkd7uYaS+/O
	 M0l7WK9J+BDFwzE5ixQU8MrzZ57zh0e0ioYSuV1qpYwzSG6oIJkqk3bQ4+YkryBuwuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798486277;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=gKVNOTHICaueO88hXQ+VPyL+6C+I+ZzoDjqDKnM97dc=;
	b=rJFRzaHjZ3EUtPYrAa+3eB9/p5VF1eext9z3loYWKlHmNMnZkB1ljQKE2Meff2+CS9gy
	 x/bGOX9Yq8x+jAn34cVRFzPOokca+8/W1yCUu18+PvS/XG9wx5uKzfiJJ6tfCZz8auGRs
	 rHZD3m1K5gSvq611kWwPjcpMssK2Hzy5IGklbqZ9QvXQoBk2rHa5CvTBV14YnHRfGSB9I
	 oYf7Bpk3QT25uByUH/xgpSYpHzjnaebQt0cGlG0C7abgo3FkcXHmcbo35aOcCMWtZL/BQ
	 GJmnP6/wRuqT5iCPkaDUk/rp2WdzvX48DTxx9Woj6wfkfz5+aG/l29MHf+R1Gy60AsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=purestorage.com;
	spf=pass smtp.mailfrom=purestorage.com;
	dkim=pass header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=QAFdLrtK;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9139C606A31F
	for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 19:31:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9139C606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=purestorage.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=purestorage.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=purestorage.com header.i=@purestorage.com header.a=rsa-sha256 header.s=google2022 header.b=QAFdLrtK
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38d03109f4cso3120545eec.0
        for <sashiko-reviews@lists.linux.dev>; Mon, 28 Dec 2026 11:31:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=purestorage.com; s=google2022; t=1798486276; x=1799091076; darn=lists.linux.dev;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=gKVNOTHICaueO88hXQ+VPyL+6C+I+ZzoDjqDKnM97dc=;
        b=QAFdLrtKj9n95majBclnUPpZSm7MsTQqy41iIqDMI6j5ZFyrFO7sQF/qLkLEp1RFrI
         +hz5NkIq9+tP2RamR/ddSBCiyE2qg9HletW2OkN327uW27pHc2PuTX0aeBWTzHmIBvGF
         wwDT7GCyzR6bjLPJ2QI14ySmKbr29CQP0DzBzjlRLSrh7tC/jiPdU6bOYcMG1CrWIbU6
         x/KMcfFFkjG2mFy/AweCvS4rm55v1KI4qvf7pXYz0lwx/D2gNCsR8ce/kIiO/sYuHtXa
         szqbDFQuYiMZT+QHTN2OZ4dJ3rwbMJbWGvET7H+14SnQ58EuH2QjTOInTv+kHd9MSGD8
         WwSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798486276; x=1799091076;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gKVNOTHICaueO88hXQ+VPyL+6C+I+ZzoDjqDKnM97dc=;
        b=V32ZGwG2HrIFnWAVAOUdUZJipDrsrWcznGte5hRZDAas3s3XXSDewNl+ajafpAY4fQ
         UewRaqa1ScMExv7xqP3TaTESt/L2Xtnt1sER2COKpGpP3ETWvOsY0rhHNq793NtUIAIO
         G9Jk/BhCvwWdz+dUCwAZdxyJed2E+wFKMSh/sMck8bf92vPDXj46hX+D+eTbd9YTzl2O
         efYEmlYDGevma1DqsDkjreiYoGBrH9tKpv0m77Ii0ov47vtrgqBP1QoAVgn1xcWJeXe+
         1S49mQKXRUHYjS1R1b9Dwnq3/zCoZ+97WCcGLdH95N7Genx5VBgnG4npykxTWlLlCUuy
         EAnQ==
X-Gm-Message-State: AB4q+uFrvJwfW+d9U22yGDU2MKW1gYIKyNu8daiy+lgL8sKSwiFTHp93
	ySusXk9PWxitM8268DfvG3QWWbd1NIbSort4wsDyP6xsQcucOP09C0hZOymwTwo/jSiEyW/cWD0
	HwzKWx4RF8QMoElO0iY1LKR0SWjYLbAaS2z23CbCCjguXO3EmIRorWiXulPkWG7Egzp1pRtSThO
	AoKyS34suuP1E906JWii4cNq5vpCoWoSSrQ9xszpw68rFo/M5mm3Y7Fm1uGTj/
X-Gm-Gg: AZFdTZdI+qtaZN9TPZOxBJ5V1s1EsLkmjerDBF5pfNAadH144PP2Yv8WCQCUg2eE2ie
	TRtSeQy352J0+Qlq+qB6emQznzjcrTqXGdi0G7pATNtXxJx0tLigAT/KpbAQc/YAV868h8tiDSm
	O8tKIhvJtz2n+Opt2ZjWDV0sYtfnGQzHeLBYDfoW4UZ4RH/Ky/a6tWlcf9+lPPWZ4sMLrB1lo7G
	rIAyYzKuv46cnNx0YMHnVWWCOotYBLc64uT0hm1EoVU0UvNO0Tv7AgxsyccOyUGEDY9XRDb/jSo
	KDvTn/seLnb5pv8oCDvtOO5VDTPOjrkpR8GJW7d/uPv7mHVxuLfBAyXday48rZgH7azV7BBjiwK
	P08s8kBEZ4EKQqg/Z6Aaiay/l6xbb4788zCoUt39kTBsmQJ753VVwKGiTjLZv/MMUAFw+2afupn
	mEbu+1a8uDKIrWlyBlCtqy1mXf5fvg3QsQ+0NK3jMjrprnuY4fz7OdaRdjHbMBwrOHtuy3kynOE
	++GOLk2sVk3eKAepnJypqDxKUt88JDeSK6ArCcFhcgyXcakDZ84yc4W0oAZkt5zqmjjIf66WQor
	i6X2EucakS8aKE+zUYT5sbiMtxrShwhQjwP72FH75n6WerGjDLKmKgydDfEyjxEljWtU2l8=
X-Received: by 2002:a05:7300:2d06:b0:35d:4185:5395 with SMTP id 5a478bee46e88-38b182a1962mr34889980eec.16.1798486275156;
        Mon, 28 Dec 2026 11:31:15 -0800 (PST)
Received: from medusa.lab.kspace.sh ([208.88.152.253])
        by smtp.googlemail.com with ESMTPSA id 5a478bee46e88-38a9a393391sm109111335eec.24.2026.12.28.11.31.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 11:31:14 -0800 (PST)
Date: Mon, 28 Dec 2026 11:31:13 -0800
From: Mohamed Khalfella <mkhalfella@purestorage.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-nvme@lists.infradead.org
Subject: Re: [PATCH v8 02/17] nvmet/debugfs: Export controller CIU and CIRN
 via debugfs
Message-ID: <20261228193113.GB1047190-mkhalfella@purestorage.com>
References: <20261224041350.4091690-1-mkhalfella@purestorage.com>
 <20261224041350.4091690-3-mkhalfella@purestorage.com>
 <sashiko-outbox-286854@kernel.org>
X-Mailing-List: sashiko-reviews@lists.linux.dev
List-Id: <sashiko-reviews.lists.linux.dev>
List-Post: <mailto:sashiko-reviews@lists.linux.dev>
List-Help: <mailto:sashiko-reviews+help@lists.linux.dev>
List-Subscribe: <mailto:sashiko-reviews+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:sashiko-reviews+unsubscribe@lists.linux.dev>
List-Owner: <mailto:sashiko-reviews+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-286854@kernel.org>

On Thu 2026-12-24 04:23:15 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] nvmet: passthru controllers expose non-zero CIU and CIRN in
>   debugfs
> - [Low] nvmet: unlocked debugfs reads of ctrl->ciu and ctrl->cirn race
>   with start
> - [Low] nvmet: unlocked reads of ctrl->ciu and ctrl->cirn in identify
>   ctrl
> --
> 
> commit ad463a8a8df52fd52bb67a9ed99de567017ef247
> Author: Mohamed Khalfella <mkhalfella@purestorage.com>
> 
> nvmet/debugfs: Export controller CIU and CIRN via debugfs
> 
> This commit adds read-only ciu and cirn files under each controller's
> debugfs directory to expose ctrl->ciu and ctrl->cirn.
> 
> > diff --git a/drivers/nvme/target/debugfs.c b/drivers/nvme/target/debugfs.c
> > index e85fe1d4c9f8d..221fa81e124fe 100644
> > --- a/drivers/nvme/target/debugfs.c
> > +++ b/drivers/nvme/target/debugfs.c
> > @@ -153,6 +153,24 @@ static int nvmet_ctrl_tls_concat_show(struct seq_file *m, void *p)
> >  NVMET_DEBUGFS_ATTR(nvmet_ctrl_tls_concat);
> >  #endif
> >  
> > +static int nvmet_ctrl_instance_ciu_show(struct seq_file *m, void *p)
> > +{
> > +	struct nvmet_ctrl *ctrl = m->private;
> > +
> > +	seq_printf(m, "%02x\n", ctrl->ciu);
> > +	return 0;
> > +}
> > +NVMET_DEBUGFS_ATTR(nvmet_ctrl_instance_ciu);
> > +
> > +static int nvmet_ctrl_instance_cirn_show(struct seq_file *m, void *p)
> > +{
> > +	struct nvmet_ctrl *ctrl = m->private;
> > +
> > +	seq_printf(m, "%016llx\n", ctrl->cirn);
> > +	return 0;
> > +}
> > +NVMET_DEBUGFS_ATTR(nvmet_ctrl_instance_cirn);
> 
> [Severity: Low]
> Can nvmet_ctrl_instance_ciu_show() and nvmet_ctrl_instance_cirn_show()
> race with nvmet_start_ctrl() updating ctrl->ciu and ctrl->cirn?
> 
> nvmet_alloc_ctrl() publishes the debugfs files before the host enables
> the controller.  When a CC.EN 0->1 transition runs nvmet_update_cc(),
> nvmet_start_ctrl() overwrites ctrl->ciu and 64-bit ctrl->cirn under
> ctrl->lock while the show callbacks read them unlocked:
> 
> CPU0                                CPU1
> nvmet_ctrl_instance_cirn_show()     nvmet_update_cc()
>                                       mutex_lock(&ctrl->lock)
>                                       nvmet_start_ctrl()
>                                         ctrl->ciu = ...
>   seq_printf(..., ctrl->cirn)           ctrl->cirn = get_random_u64() ? : 1
>     <-- data race / 64-bit tear       mutex_unlock(&ctrl->lock)
> 
> On 32-bit architectures, the unlocked 64-bit read of ctrl->cirn can tear
> and return a value matching neither instance, breaking CCR correlation
> and triggering KCSAN.  Holding ctrl->lock while reading ctrl->ciu and
> ctrl->cirn in both show handlers would avoid this race.

Right, but this is a debugging interface. Even if I update the code to
take ctrl->lock it is possible to get inconsistent values of ciu and
cirn.

> 
> [Severity: Low]
> Does nvmet_execute_identify_ctrl() from commit "nvmet: Rapid Path Failure
> Recovery set controller identify fields" have a similar unlocked read of
> ctrl->ciu and ctrl->cirn?
> 
> drivers/nvme/target/admin-cmd.c:nvmet_execute_identify_ctrl() {
>     ...
> 	if (!nvmet_is_disc_subsys(ctrl->subsys)) {
> 		id->ciu = ctrl->ciu;
> 		id->cirn = cpu_to_le64(ctrl->cirn);
> 		id->ccrl = NVMF_CCR_LIMIT;
> 	}
>     ...
> }
> 
> On transports that dispatch admin requests asynchronously (such as
> nvme-loop queuing each request onto unbound nvmet_wq), an in-flight
> Identify Controller command can run concurrently with a CC.EN 1->0->1
> transition in nvmet_update_cc() -> nvmet_start_ctrl():
> 
> CPU0                                CPU1
> nvmet_execute_identify_ctrl()       nvmet_update_cc()
>   id->ciu = ctrl->ciu                 mutex_lock(&ctrl->lock)
>                                       nvmet_start_ctrl()
>                                         ctrl->ciu = ...
>                                         ctrl->cirn = get_random_u64() ? : 1
>   id->cirn = cpu_to_le64(ctrl->cirn)  mutex_unlock(&ctrl->lock)
>     <-- mismatched (ciu, cirn)
> 
> This can return a (ciu, cirn) tuple mixing old and new instances (or a
> torn 64-bit cirn on 32-bit architectures), causing later CCR commands
> using that tuple to fail to match the target controller.  Acquiring
> ctrl->lock while reading ctrl->ciu and ctrl->cirn would prevent this.

Responed to this one in patch 1.

> 
> [ ... ]
> 
> > @@ -287,6 +305,10 @@ int nvmet_debugfs_ctrl_setup(struct nvmet_ctrl *ctrl)
> >  	debugfs_create_file("tls_key", S_IRUSR, ctrl->debugfs_dir, ctrl,
> >  			    &nvmet_ctrl_tls_key_fops);
> >  #endif
> > +	debugfs_create_file("ciu", S_IRUSR, ctrl->debugfs_dir, ctrl,
> > +			    &nvmet_ctrl_instance_ciu_fops);
> > +	debugfs_create_file("cirn", S_IRUSR, ctrl->debugfs_dir, ctrl,
> > +			    &nvmet_ctrl_instance_cirn_fops);
> >  	return 0;
> >  }
> 
> [Severity: Low]
> Should ciu and cirn be exposed with non-zero values for passthru
> controllers?
> 
> nvmet_alloc_ctrl() and nvmet_start_ctrl() populate non-zero ctrl->ciu
> and ctrl->cirn for any non-discovery subsystem, including passthru,
> while nvmet_passthru_override_id_ctrl() zeroes id->ciu, id->cirn, and
> id->ccrl in Identify Controller responses.
> 
> Reading ciu and cirn in debugfs for a passthru controller therefore
> returns non-zero values that contradict what the host receives, breaking
> host-to-target correlation.  Checking nvmet_is_passthru_subsys() before
> creating these files (or when showing them) would keep them consistent.
> 

Right, added nvmet_is_passthru_subsys() check to return 0 and make it
consistent with Identify Controller response.

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261224041350.4091690-1-mkhalfella@purestorage.com?part=2

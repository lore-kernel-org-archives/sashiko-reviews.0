Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796759153;
	b=zLT71vvGkbdE+QWhhAo/FDgYpg1uRIjICd1TcJNIJ0TinOLK7L0GeFdlR2uGfUYB/gbA
	 jX5D8Y6mfa7L2eL9v5dSizfsjgE4/xtH9BNehw460nKxSsa/hailMfpkD4j+z5Gv46rUR
	 U9zfpKBNzsZT4CUbFAEgS3gKxwdkt/nGA2UTgorFmdwCD5/ElyN084d+W/1jThBxFtJ+c
	 cLRtF4xNnDIE97uVR1GKnovT+7m5FOHPXjD+YHMs8xRhEQvEBAznxGAFLZzxq/aNzwu6n
	 dCv4pXQzcMghqw4sn4mezXSPAyRsqeSw38freFtwggTK8jaBYX205ir+BBKxOd9YQlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796759153;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=RJZ19GE3pxpsFrniovHgH0Fd/K8ueKUfFItZ7ZSf4lc=;
	b=BdgnldasmRgRypxDOo9+6WDYrzBl+aSeGCXtFAKBlqFI3R30FSk27eYiLR+JI2wefFxV
	 vpN9VpF2Xh1hChcGfUckyNkaXE96maEFvtgslwjHQPgGigB+FdMsZQ6CmpY0psDY+h6jp
	 E9y7nrUQVVIaY7VQ6icqdMU//74Yzq3LH/1qC8BTkoa2Nqci2GGPpRjDe/08lIc/srbYo
	 Dh4sXOgsNPtW9jkXhKqnQhxaP6lwHsyn0aJHKnHsHEcr0D1wtQLZcyAXmIgOJ7y8DGn+2
	 AykivPXFFQqthtyAIaaV9v6w4ytcEEgCF+QKYqwuT55bTzKLoL8Nazc2/E+/b88ptjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5zYywLO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7274A606A32D;
	Tue,  8 Dec 2026 19:45:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K5zYywLO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A15D51F0092B;
	Tue,  8 Dec 2026 19:45:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796759152;
	bh=RJZ19GE3pxpsFrniovHgH0Fd/K8ueKUfFItZ7ZSf4lc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=K5zYywLOCV2nwFi/Jvc1ct/qQ+w4HPG4vetDwlPp0/cr7uCErxe+dj0VZAMe+52Gr
	 yoo4ZtEH7kwQ5PmQUFlMogG5rfjve9b6iS2A2vNRj/ZBmx/xKB7P8Q17YTaNwRQjOw
	 Q/gsqhSFKATqeTrR98O2kbxltk+Y1HfrWQb47F2gO44KZeHtiCQ2LBPYSKZpGanTPP
	 aD4d3TzfCIFW609rpqWLYzMi3KR5YPNc30MiY6mfs245lqEq5IqlOx5vJLhnMSZ7a+
	 OzLUHR/dpP1SAEjU9bUtoQI3tlJEM0Z5VamOwkU+LOErdzHPx4bZmBpZwlM+Qr+CNF
	 WJQT/SE9pfT8g==
Date: Tue, 8 Dec 2026 13:45:50 -0600
From: Rob Herring <robh@kernel.org>
To: sashiko-reviews@lists.linux.dev, andersson@kernel.org
Cc: Maxim Storetvedt <mstoretv@cern.ch>, devicetree@vger.kernel.org,
	conor+dt@kernel.org
Subject: Re: [PATCH v9 3/3] arm64: dts: qcom: Add hamoa Samsung Galaxy Book4
 Edge devicetrees
Message-ID: <20261208194550.GB2206218-robh@kernel.org>
References: <20261122184337.6551-1-mstoretv@cern.ch>
 <20261122184337.6551-4-mstoretv@cern.ch>
 <sashiko-outbox-228235@kernel.org>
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
In-Reply-To: <sashiko-outbox-228235@kernel.org>

On Sun, Nov 22, 2026 at 07:14:04PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 10 potential
> issues to consider:
> - [High] arm64: dts: qcom: swapped vdda-phy and vdda-pll supplies on USB
>   QMP PHYs
> - [High] arm64: dts: qcom: missing required QREF and refgen supplies on
>   tcsr node

Now warning in linux-next:

      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-refgen2-1p2-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-refgen2-0p9-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-refgen0-1p2-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-refgen0-0p9-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qreftx1-1p2-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qreftx1-0p9-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qreftx0-1p2-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qreftx0-0p9-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrx4-0p9-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrx3-0p9-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrx2-0p9-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrx1-0p9-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrx0-0p9-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrpt4-0p9-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrpt3-0p9-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrpt2-0p9-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrpt1-0p9-supply" is a required property
      4 clock-controller@1fc0000 (qcom,x1e80100-tcsr): "vdda-qrefrpt0-0p9-supply" is a required property

> - [Medium] arm64: dts: qcom: missing required input regulator supplies
>   on wcn7850-pmu

And this too:

      4 wcn7850-pmu (qcom,wcn7850-pmu): "vdd-supply" is a required property
      4 wcn7850-pmu (qcom,wcn7850-pmu): "vddrfa1p8-supply" is a required property
      4 wcn7850-pmu (qcom,wcn7850-pmu): "vddrfa1p2-supply" is a required property
      4 wcn7850-pmu (qcom,wcn7850-pmu): "vddio-supply" is a required property
      4 wcn7850-pmu (qcom,wcn7850-pmu): "vdddig-supply" is a required property
      4 wcn7850-pmu (qcom,wcn7850-pmu): "vddaon-supply" is a required property


Please fix and answer all these other issues.


> - [Medium] arm64: dts: qcom: perst-gpios and wake-gpios placed on pcie4
>   host bridge
> - [Medium] arm64: dts: qcom: conflicting bias and invalid input-enable
>   on edp0_hpd
> - [Medium] arm64: dts: qcom: regulator-always-on on eDP supplies blocks
>   power cycle
> - [Medium] arm64: dts: qcom: missing dp2 link-frequencies and 2-lane cap
>   on dp0/dp1
> - [Low] arm64: dts: qcom: unreferenced eusb5_repeater node on i2c5
> - [Low] arm64: dts: qcom: undocumented panel compatibles in Galaxy Book4
>   Edge DTS
> - [Low] arm64: dts: qcom: duplicate USB overrides, unused nodes, and
>   unsorted Makefile
> --
> 
> commit d8fc3a638460db0faa7ace6cf5fae6502026e75f
> Author: Maxim Storetvedt <mstoretv@cern.ch>
> 
> arm64: dts: qcom: Add hamoa Samsung Galaxy Book4 Edge devicetrees
> 
> This commit adds a shared devicetree include and board devicetrees for the
> 14-inch and 16-inch SKUs of the Samsung Galaxy Book4 Edge.
> 
> > diff --git a/arch/arm64/boot/dts/qcom/x1-samsung-galaxy-book4-edge.dtsi b/arch/arm64/boot/dts/qcom/x1-samsung-galaxy-book4-edge.dtsi
> > new file mode 100644
> > index 0000000000000..450b9086fbbe7
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/qcom/x1-samsung-galaxy-book4-edge.dtsi
> [ ... ]
> > +	vreg_octa_vdd: regulator-octa-vdd {
> > +		compatible = "regulator-fixed";
> > +
> > +		regulator-name = "VREG_OCTA_VDD";
> > +		regulator-min-microvolt = <1800000>;
> > +		regulator-max-microvolt = <1800000>;
> > +
> > +		gpio = <&tlmm 111 GPIO_ACTIVE_HIGH>;
> > +		enable-active-high;
> > +
> > +		pinctrl-0 = <&octa_vdd_en>;
> > +		pinctrl-names = "default";
> > +
> > +		startup-delay-us = <1000>;
> > +		regulator-enable-ramp-delay = <1000>;
> > +
> > +		regulator-always-on;
> > +		regulator-boot-on;
> > +	};
> > +
> > +	vreg_display_vdd: regulator-display-vdd {
> > +		compatible = "regulator-fixed";
> > +
> > +		regulator-name = "VREG_DISPLAY_VDD";
> > +		regulator-min-microvolt = <3300000>;
> > +		regulator-max-microvolt = <3300000>;
> > +
> > +		gpio = <&tlmm 120 GPIO_ACTIVE_HIGH>;
> > +		enable-active-high;
> > +
> > +		pinctrl-0 = <&display_vdd_en>;
> > +		pinctrl-names = "default";
> > +
> > +		startup-delay-us = <400000>;
> > +		regulator-enable-ramp-delay = <400000>;
> > +
> > +		vin-supply = <&vreg_octa_vdd>;
> > +
> > +		regulator-always-on;
> > +		regulator-boot-on;
> > +	};
> > +
> > +	vreg_edp_3p3: regulator-edp-3p3 {
> > +		compatible = "regulator-fixed";
> > +
> > +		regulator-name = "VREG_EDP_3P3";
> > +		regulator-min-microvolt = <3300000>;
> > +		regulator-max-microvolt = <3300000>;
> > +
> > +		gpio = <&tlmm 70 GPIO_ACTIVE_LOW>;
> > +
> > +		pinctrl-0 = <&edp_reg_en>;
> > +		pinctrl-names = "default";
> > +
> > +		startup-delay-us = <1000>;
> > +		regulator-enable-ramp-delay = <1000>;
> > +
> > +		vin-supply = <&vreg_display_vdd>;
> > +
> > +		regulator-always-on;
> > +		regulator-boot-on;
> > +	};
> 
> [Severity: Medium]
> Does setting regulator-always-on on vreg_edp_3p3, vreg_display_vdd, and
> vreg_octa_vdd prevent the eDP panel from power-cycling across blank or
> suspend?
> 
> Both board files bind &panel to the samsung,atna33xc20 driver with
> power-supply = <&vreg_edp_3p3>.  When atana33xc20_disable() drops
> enable-gpios (EL_ON3), the panel hardware requires a full power cycle via
> regulator_disable() in atana33xc20_unprepare() -> atana33xc20_suspend()
> before the next enable, or the backlight does not turn back on.  With
> regulator-always-on set on this supply chain, _regulator_disable() skips
> disabling the GPIO regulators.
> 
> [ ... ]
> 
> > +	vreg_wcn_3p3: regulator-wcn-3p3 {
> > +		compatible = "regulator-fixed";
> > +
> > +		regulator-name = "VREG_WCN_3P3";
> > +		regulator-min-microvolt = <3300000>;
> > +		regulator-max-microvolt = <3300000>;
> > +
> > +		gpio = <&tlmm 214 GPIO_ACTIVE_HIGH>;
> > +		enable-active-high;
> > +
> > +		pinctrl-0 = <&wcn_sw_en>;
> > +		pinctrl-names = "default";
> > +
> > +		regulator-boot-on;
> > +		regulator-always-on;
> > +	};
> [ ... ]
> > +	wcn7850-pmu {
> > +		compatible = "qcom,wcn7850-pmu";
> > +
> > +		wlan-enable-gpios = <&tlmm 117 GPIO_ACTIVE_HIGH>;
> > +		bt-enable-gpios = <&tlmm 116 GPIO_ACTIVE_HIGH>;
> > +
> > +		pinctrl-0 = <&wcn_wlan_bt_en>;
> > +		pinctrl-names = "default";
> 
> [Severity: Medium]
> Are the required input supplies missing on wcn7850-pmu?
> 
> The qcom,wcn7850-pmu binding requires vdd-supply, vddio-supply,
> vddaon-supply, vdddig-supply, vddrfa1p2-supply, and vddrfa1p8-supply.
> Without them, dtbs_check fails, vreg_wcn_3p3 is left unreferenced, and
> pwrseq_qcom_wcn_probe() falls back to dummy regulators instead of managing
> the WCN7850 input rails.
> 
> [ ... ]
> 
> > +&i2c5 {
> > +	clock-frequency = <400000>;
> > +
> > +	status = "okay";
> > +
> > +	eusb5_repeater: redriver@43 {
> > +		compatible = "nxp,ptn3222";
> > +		reg = <0x43>;
> > +		#phy-cells = <0>;
> > +
> > +		vdd3v3-supply = <&vreg_l13b_3p0>;
> > +		vdd1v8-supply = <&vreg_l4b_1p8>;
> > +
> > +		reset-gpios = <&tlmm 7 GPIO_ACTIVE_LOW>;
> > +
> > +		pinctrl-0 = <&eusb5_reset_n>;
> > +		pinctrl-names = "default";
> > +	};
> > +};
> 
> [Severity: Low]
> Is eusb5_repeater (along with eusb5_reset_n) intentionally left without a
> consumer?  No USB HS PHY references <&eusb5_repeater> in this dtsi or
> either board file, and on the 14-inch model i2c5 is enabled solely for
> this unreferenced repeater node.
> 
> [ ... ]
> 
> > +&mdss_dp0 {
> > +	status = "okay";
> > +};
> > +
> > +&mdss_dp0_out {
> > +	data-lanes = <0 1>;
> > +	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
> > +};
> > +
> > +&mdss_dp1 {
> > +	status = "okay";
> > +};
> > +
> > +&mdss_dp1_out {
> > +	data-lanes = <0 1>;
> > +	link-frequencies = /bits/ 64 <1620000000 2700000000 5400000000 8100000000>;
> > +};
> > +
> > +&mdss_dp2 {
> > +	status = "okay";
> > +};
> > +
> > +&mdss_dp2_out {
> > +	data-lanes = <0 1 2 3>;
> > +};
> 
> [Severity: Medium]
> Should mdss_dp2_out specify link-frequencies, and should mdss_dp0_out and
> mdss_dp1_out keep the 4 data-lanes from hamoa.dtsi?
> 
> Without link-frequencies on mdss_dp2_out, msm_dp_link_parse_dt() falls
> back to DP_LINK_RATE_HBR2 (5.4 Gbps) instead of HBR3 (8.1 Gbps) on the
> link feeding the RTD2171 HDMI bridge (and data-lanes = <0 1 2 3> is
> already set in hamoa.dtsi).  Conversely, overriding data-lanes to <0 1> on
> mdss_dp0_out and mdss_dp1_out caps max_dp_lanes to 2 in
> msm_dp_link_parse_dt(), preventing 4-lane DisplayPort Altmode on both
> USB-C ports.
> 
> [ ... ]
> 
> > +&pcie4 {
> > +	perst-gpios = <&tlmm 146 GPIO_ACTIVE_LOW>;
> > +	wake-gpios = <&tlmm 148 GPIO_ACTIVE_LOW>;
> > +
> > +	pinctrl-0 = <&pcie4_default>;
> > +	pinctrl-names = "default";
> > +
> > +	status = "okay";
> > +};
> > +
> > +&pcie4_phy {
> > +	vdda-phy-supply = <&vreg_l3i_0p8>;
> > +	vdda-pll-supply = <&vreg_l3e_1p2>;
> > +
> > +	status = "okay";
> > +};
> > +
> > +&pcie4_port0 {
> > +	wifi@0 {
> 
> [Severity: Medium]
> Should perst-gpios and wake-gpios on &pcie4 be moved to &pcie4_port0 as
> reset-gpios and wake-gpios?
> 
> Because hamoa.dtsi defines the pcie4_port0 Root Port child node, keeping
> perst-gpios on the host bridge triggers a boot warning in
> qcom_pcie_parse_perst() ("Reusing PERST# from Root Complex node. DT needs
> to be fixed!"), and pci_configure_of_wake_gpio() looks up wake-gpios on
> the Root Port node (&pcie4_port0) rather than &pcie4.
> 
> [ ... ]
> 
> > +&swr2 {
> > +	status = "okay";
> > +
> > +	/* WCD9385 TX */
> > +	wcd_tx: codec@0,3 {
> > +		compatible = "sdw20217010d00";
> > +		reg = <0 3>;
> > +		qcom,tx-port-mapping = <2 2 3 4>;
> > +	};
> > +};
> > +
> > +&tlmm {
> 
> [Severity: High]
> Is the &tcsr override missing its required QREF and refgen regulator
> supplies?
> 
> Per qcom,x1e80100-tcsr.yaml and commit d9d07e230c45 ("arm64: dts: qcom:
> hamoa/purwa: Add QREF regulator supplies"), &tcsr requires all 18
> vdda-qref* and vdda-refgen* supply properties.  Without them, dtbs_check
> reports 18 missing required properties, qcom_clk_ref_register() falls back
> to dummy regulators, and QREF LDOs with no other consumer (such as
> vreg_l1d_0p8 powering repeater/receiver 4 for TCSR_USB4_1_CLKREF_EN on
> usb_1_ss1_qmpphy, and vreg_l3c_0p8 on the 14-inch SKU) are never enabled
> and get turned off as unused at late init.
> 
> [ ... ]
> 
> > +	edp0_hpd_default: edp0-hpd-default-state {
> > +		pins = "gpio119";
> > +		function = "edp0_hot";
> > +		bias-pull-down;
> > +		input-enable;
> > +		drive-strength = <2>;
> > +	};
> 
> [Severity: Medium]
> As reported by Antheas Kapenekakis on v8 [1], redefining edp0_hpd_default
> here merges bias-pull-down with the bias-disable property already defined
> in hamoa.dtsi, leaving both mutually exclusive bias properties in the
> compiled DTB, and adds input-enable which is disallowed by
> qcom,tlmm-common.yaml.  Can this override in &tlmm be dropped so &mdss_dp3
> uses the edp0_hpd_default definition from hamoa.dtsi directly?
> 
> [ ... ]
> 
> > +&usb_1_ss0 {
> > +	status = "okay";
> > +};
> > +
> > +&usb_1_ss0_hsphy {
> > +	vdd-supply = <&vreg_l3j_0p8>;
> > +	vdda12-supply = <&vreg_l2j_1p2>;
> > +
> > +	status = "okay";
> > +};
> > +
> > +&usb_1_ss0_qmpphy {
> > +	vdda-phy-supply = <&vreg_l2j_1p2>;
> > +	vdda-pll-supply = <&vreg_l1j_0p8>;
> > +
> > +	status = "okay";
> > +};
> > +
> > +&usb_1_ss0 {
> > +	dr_mode = "host";
> > +};
> > +
> > +&usb_1_ss0_dwc3_hs {
> > +	remote-endpoint = <&pmic_glink_ss0_hs_in>;
> > +};
> > +
> > +&usb_1_ss0_qmpphy_out {
> > +	remote-endpoint = <&pmic_glink_ss0_ss_in>;
> > +};
> > +
> > +&usb_1_ss1 {
> > +	status = "okay";
> > +};
> > +
> > +&usb_1_ss1_hsphy {
> > +	vdd-supply = <&vreg_l3j_0p8>;
> > +	vdda12-supply = <&vreg_l2j_1p2>;
> > +
> > +	status = "okay";
> > +};
> > +
> > +&usb_1_ss1_qmpphy {
> > +	vdda-phy-supply = <&vreg_l2j_1p2>;
> > +	vdda-pll-supply = <&vreg_l2d_0p9>;
> > +
> > +	status = "okay";
> > +};
> > +
> > +&usb_1_ss1 {
> > +	dr_mode = "host";
> > +};
> > +
> > +&usb_1_ss1_dwc3_hs {
> > +	remote-endpoint = <&pmic_glink_ss1_hs_in>;
> > +};
> > +
> > +&usb_1_ss1_qmpphy_out {
> > +	remote-endpoint = <&pmic_glink_ss1_ss_in>;
> > +};
> > +
> > +&usb_1_ss2_qmpphy {
> > +	vdda-phy-supply = <&vreg_l2j_1p2>;
> > +	vdda-pll-supply = <&vreg_l2d_0p9>;
> 
> [Severity: High]
> Are vdda-phy-supply and vdda-pll-supply swapped on usb_1_ss0_qmpphy,
> usb_1_ss1_qmpphy, and usb_1_ss2_qmpphy (as well as usb_mp_qmpphy0 in
> x1e84100-samsung-galaxy-book4-edge-16.dts)?
> 
> On Hamoa QMP PHYs (compare mdss_dp3_phy, pcie4_phy, ufs_mem_phy, and
> commit 4458dcd38295 ("arm64: dts: qcom: hamoa: Fix swapped USB QMP PHY
> vdda-phy/vdda-pll supplies")), vdda-phy-supply is the ~0.88V/0.9V rail
> (vreg_l1j_0p8, vreg_l2d_0p9, or vreg_l3c_0p8) and vdda-pll-supply is the
> 1.2V rail (vreg_l2j_1p2 or vreg_l3e_1p2).  The QMP PHY drivers apply
> different load votes to each rail (21800 uA on vdda-phy vs 36000 uA on
> vdda-pll), so swapping them sets the wrong load constraints on the backing
> LDOs.
> 
> [Severity: Low]
> This isn't a bug, but &usb_1_ss0 and &usb_1_ss1 are each opened twice
> here instead of combining status = "okay" and dr_mode = "host" into a
> single override block per node.  Also, in this .dtsi, /dts-v1/; and the
> root model/compatible properties are redundant with the top-level .dts
> files, &camcc status = "okay" is redundant with hamoa.dtsi, and the new
> DTB entries in arch/arm64/boot/dts/qcom/Makefile are appended after the
> x1p* targets instead of in alphabetical order after x1e80100-qcp.
> 
> > diff --git a/arch/arm64/boot/dts/qcom/x1e80100-samsung-galaxy-book4-edge-14.dts b/arch/arm64/boot/dts/qcom/x1e80100-samsung-galaxy-book4-edge-14.dts
> > new file mode 100644
> > index 0000000000000..333a69a8a459b
> > --- /dev/null
> > +++ b/arch/arm64/boot/dts/qcom/x1e80100-samsung-galaxy-book4-edge-14.dts
> [ ... ]
> > +&panel {
> > +	compatible = "samsung,atna40cu07", "samsung,atna33xc20";
> > +};
> 
> [Severity: Low]
> Are the panel compatible strings samsung,atna40cu07 (here) and
> samsung,atna60cl07 (in x1e84100-samsung-galaxy-book4-edge-16.dts)
> documented in Documentation/devicetree/bindings/display/panel/samsung,atna33xc20.yaml?
> Without binding entries for them, dtbs_check fails schema validation on
> both targets.
> 
> [1] https://lore.kernel.org/r/CAGwozwEgiynMJ=DBcuyLR+1CdDuW=aV1td9Cx-k8=4SDn159nw@mail.gmail.com
> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261122184337.6551-1-mstoretv@cern.ch?part=3
